<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page session="true" %>
<%@ page import="java.util.*, com.avi.model.Event" %>
<%
    List<Event> eventsList = (List<Event>) session.getAttribute("eventsList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Event Registration System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- FontAwesome CDN for user icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; scroll-behavior: smooth; }
        body, html { font-family: 'Segoe UI', sans-serif; }

        nav {
            position: fixed; top: 0; width: 100%;
            background: rgba(0, 0, 0, 0.7);
            display: flex; justify-content: space-between;
            align-items: center; padding: 15px 50px; z-index: 1000;
        }
        .logo { color: #fff; font-size: 24px; font-weight: bold; }
        nav ul { list-style: none; display: flex; gap: 25px; }
        nav ul li a {
            color: white; text-decoration: none; font-size: 16px;
        }
        nav ul li a:hover { color: #00ccff; }

        .auth-buttons a {
            margin-left: 15px;
            padding: 8px 16px;
            border: 1px solid white;
            border-radius: 5px;
            color: white;
            text-decoration: none;
        }
        .auth-buttons a:hover { background: white; color: black; }

        .user-icon {
            margin-left: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border: 1px solid #00ff88;
            border-radius: 5px;
            background-color: rgba(0, 255, 136, 0.1);
        }
        .user-icon i {
            color: #00ff88;
            font-size: 20px;
        }
        .user-icon span {
            color: #00ff88;
            font-weight: bold;
        }

        .hero {
            background: url('data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMSEhUSEhMVFRUVFRUVFxgVGBUXGBUVFRUXFxUWFRgYHSggGBolGxcVITEhJSkrLi4uFx8zODMsNygtLisBCgoKDg0OGhAQGy8lICUtLy0tLS0tLS0tLS0vLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLf/AABEIAK0BIwMBEQACEQEDEQH/xAAbAAACAwEBAQAAAAAAAAAAAAACAwEEBQAGB//EAEgQAAEDAQQGBggDBQYFBQAAAAEAAhEDBBIhMQVBUWFxkQaBobHR8BMUIjJCUsHhYnKSgqKy0vEWIzNDU+IVc5PCwwckNGOD/8QAGgEAAgMBAQAAAAAAAAAAAAAAAQIAAwQFBv/EADcRAAIBAgMFBgUEAgIDAQAAAAABAgMREiExBBNBUfAiYXGRobEFgcHR4RQyQlIj8YKSYnKiFf/aAAwDAQACEQMRAD8A+MOMrqMqBQINLsOI88EyeVg3sQzZt17t/YigoY1oJjIRuzwzOvWnSTdhkk3YmnUgRG3ns7vObJ2y6668RGVlYl9Q8Nc49XnyGc31114ZIuTCZaDr5po1X8xlUZbo2k68RlvHNa6W1Sjk8111mXwrNZMugA4hdKLTV0aVZ5oi4iSwJaoCwJaoLYEtUBYAtQBYgtUBYEtUBYEhAWxBCgrQJCAGgSFBWiCFBLEXUANAQoLYghQWxEIC2IIUAQoQkqEOUIQ04+OKDV0RPM0GB0e+8D8DABzkLmVsCf7Y/N/7fkb4KWG+Jrwj+UV6tSn81V3EgDslZZt8l8k/wI5U+cn5fkqOxyEDiq3Veit6dfQpavmkBdQUVe3X0FOKaUv65ejIQQq3nmQ6UQEIEGHIIohB8+eSLIG10mTz2HajivqNe+oy4bvAwd4OLe0Eck/8b9d319BrXjfruDaZMA5GZ2jVO+Y/UrE7uy66+o6s8l119TmtHxDDd1fdBd+gElxHuokEEYyOokRh2gcVfu2mmuPX1t4ljp5povWLEYZLobK7q6NNDNZDy1ay+xBYgSwJaoCwBaoLYEtUBhBLUBbAlqgLAlqALAlqgjQJaoBoEhQVog7PPNCwtgS1QWwJCgrQJaoK0QQoK0DCDFsRCgtiEAEuCCZCxZWtGbsdjRJ5+BVFZyayWXfp18i+kop5vPu16+Y54aZJa4xjL3QOQ6znqWCV45pr5K/49DS1GWqb8X9PyVydoa0a4ETunPis01ZviIs9Uku72+4mrUnEDzuCkXKMdbe5VOSk8kA9sYa/qUsgNWyFOQlpf5eQh0I2j3kJe0jNKRq2oKAA9QRQTiMEWQgeeYQIOY+QRuRTCmPNAm85uV7CNhJj6clocL3a0uXbu95R5i6Rxg+fFLF8CtXvYv6PeJuOydlx2jzq4rZss1iwy0fXX+zVQknLC+JpUbPd87c106VPBc206eEYWK0ssJLxtVW+he1yvHEK4rFZ5jWAc2EsmlqBpLUCAclIyjLQVWegJYiCwJaoCwBagLhBLVBWgS1QVoEtQFsCWqCtAlqgrQJaoK0CWoCtEXVBWgS1QVoEtUFaJFEkFwGDYk7JwCVtJ2FaFwoCw6m8xGQ1xhhsWes4QzevAsg5acA/ad18vuMByXLqTcnZI0RjJkOs2OPLZrxSR0xBdHOzBuR7UYCAN518lIpzbb4JvyA0ln8vmQQJM4+ce1GEXLCrcOn1yFsk2UwzvKp19SnDkGafDt8FtjTi82lx4vmLYh7STGeG7ILGM027CwgINpavPWmSGjqa1msxe0tI94Egj4SMXCN+OrDgtNNYlhfH6a9fQ3U6bmsL46d1tevoZdazluJEYjtF4DlHNZ5wcdTHKDjn1zFsPnbuSoRG1ogB15uoxhrBgx51hbtlzvHrj14HQ2WzTXXX0E6SsFwk7HRxMNvR1uaOaFahgb8ft90JXoOLb66zDsFOTjlIE7CTAdzuz+bijQjeWent3+dvPxJRjd56dZ+3n4noGswxzXbjeyudWKyzBdT2otpakaXEzbXZWuPvCdmvqgrn16NOTunmYqtKEnrmJstUsMHFs9YVdCtKm7P9vsJSnKDs9CLc6866DhGY8fOSm0zxywp5ArNydkTZmY5xuOtNs6tPFewaUbPUuFq6RrsCWIWFsAWKWBYAsQsI0CWKCtAligrQBYgK0CWqCtEFigrQJagK0CWqCtAFqgtgS1AVoEsUFsSyluknIDWs9atbKOvsNGnct07PGcEjH8LNmHxHnulYHByzl+X9vfnY1QppPvXkvu/rpctUxGIGeEnNzt+4bNyoqRv2eXkuuZpjZZrj5vrl7laqM4xwgcSc/rwStpJLv9iqS1t1fq/gKt4DWtbqk8cIBPHNWUo/4pvut53f2Kdo7OGPf7W/IhlO87DAAY+CuS3Uli1wr3KlHePLQOrTg8CPosUYt/O5dNJPwE1MCRswXRpSmoKz9UvSxkmliYhjZk49Ww4ELm2Ale4EZ+cULC2JbkEyJ3notBtDgMMzkNoGrqAI4RsjZsyzt11y/wBHU2O0l1114GvpXRIq3T8LbzjvJj6ArdX2dVLM27RsyqWfBZnkalgcL5dAunLeQ8gD9BXJdJq9+H5+xxXQfavlb8/YdoitcqsngdhBkRxgmN/FPQqOnUi+uQ+zz3dRXPW22xBwyyx7Q48y1q7Vakprrx+iO1WoqS68fsUrDossEHZj1gTy9rmqaOzYFZ9dZ+ZRS2ZxyfXWYOlraWQxkXjmYmOpDa9olTtGOom1bRKnaMdTI9FWfiS4yYE49mSwYatTPMwqNWebbKluZdw19XXCpqRcciqorCG2h0XSc/Pnik3j0Ym8k8mWbNN27txJ2Dx8VZTu42Lad2rDgWx7OJ36k7mtIjXS/aa1hc4t1gwQYwkHMHwXW2WbnT7XA30G5RzGGmtRa0AaagLAFiFhGgTTUFsAWKCtAliFhWgCxCwrRBYoK0CWICtAliArQJpqCWBNNAVoH0ark29NOZFEa0RgIvHNxyA19W3yFVgXHTlxb+r671Ym1lHXi+S+i58/QNuponPrJOAJ/EewKucbK719Elr8l6stVsox/Lb+r/8AlfMZekujJsMbve8xPVCzumopJ8e0/wD1XD5j4rttcMl4vj8gGtlwjKXfwkN7IWdQebeqSfm1f6h1at3+zsU7abztw+pJ+q6NCjaKT7vRJfR+Zg2ieKeXWdyKI1eY1oVoO7l4ddce/NGlLK3XXWmQ+0Nnr7YGpYYK1rGmebKNpb7R4q2lUagkk/kZKsU5sTQdGOrX14T2lY4iRdh9cgMLW5SB2T4d2pGT7NkWzaUbIVQpzA70FoVqJ7LQFgJMzEAas+vXqW/ZI3dztbFQk87nojSXTxHVcTL0nocVBEZmcMNR8Qs9WipoxV9kU0eS0hY7tdsa3MmMPfLnnsnkubVhap1xuzkVqWGqvl63Z7mnSwHAdy7cXkj0EVkjjSTXJYpO0a2XOOJOZ3bFTuY3bZmezRu5PiZVt0hBuUKZeQCCcgN3nJZqm02ypxuY6u0JPDSjc81bK7nElwHh4Bcuc5Td2cupOUndldgVVytIM1iMB17xvTKWVg4mtC3YyXEnCRmYGH2VtNtstpttl1tWpTxugRnGRGorVGpUou9jSpVKbvY17PUa9sgjfGpdalVVSN0b6c41I3QZpq0fCAaagrQBpqC2ANNSwjQBpoCtE0TdcHXWuicHC80yCMR1zxASyjiVvYVxuK9GmFaBNNLYVoEsQsK0CWIWFsCWJWI0CWeeXggLY67HnZl1BK1cKyXXX5OYIBOvEDifePLDrVc44nbz8FovPP5DReGLlx0Xi9X5ZfMmmIujZeeeMQ3u7VXUjicnztH1z9/QaDwqK8ZemXt6gudEbh2wzwKEaSd2+P3l90JKeG1uskVvRrUZWiLiD5k7iwD2f0XP3dml139fLgjbiTXXXV+JTq5lGjiUFmUTs5MuaP0ReAvYTET8V4gQO9YIxuX0tkxLN2+pn26rmy6AGktEGYIInHXlHCEJvKxmqy/jbTItWWmA1oIDXGMXDOcjvCCLIxSWeps6ONUObA2yCJIGuIzCtpyakbKDqpppHtqDCWgnYutGd0d+KvEI0k2INjGtuhr9UH4Y7QCGnk88lROkpTuYKuy46i5dfc1BRWlSNuEg0kbgwi6lCRG1G4rjcy9I2BraRa0QMZ37Z2qirCKhZIx16EY07RR4u2U7gN8ATiG7i7XtMDtXImmlZnDqRw6mZfM8VXYz3YdAlrgSMJgz3dqKyYY3TuaztGuYfSMxF2YzwOMd46lp3Tj2loa3QcXjjy6+xqaFIqS2QRs1t3HdORGC2bJaV4vNe3Xka9laqXT/ANB2OxGnVj4SPP1VlCk6VW3Bko0pUqtuaNI010Dc0AaaIrQBpqCNCzTRFaBNNQVoA00BWgTTUFsAaaAjQJpoCtAliAtgbiVitAmmlFsCaaDFsQ5iWwHmA4duHJCwHcEsREaBLFAWILEBbEXcErjd3CpWQv0SMIJJIV5u5o1rcfdp3rxhjIiBtIA2ATPBcJVOJ05V28o66IzekFg9CykBN14cROciAe09qrZn2uhu4wtozTtNhxayIdIaNuDct+AB6wir2sXVKPawrUTFeg8Pa0kYExkSBjnxKKlZlT3tKWJI9po7pLRfTaXSHRiAJk6yFrVc7tH4jSnBOWpo2G306uDZB2EKxVjTRr06uhcNFOqxfgKGkrW2iJc1zvygGOZCj2ixm2itGjqm/ArWDTFGq29euwYIdAjfw+6MdpTRTR2ylUjivbxEHTLLwbkCYDnYSNZhPv0hP1kMWH1LNK10KpuNqMcdk44d6dVovK5dGrSqPCmmeS6YWJxfljhdA1AfEd+KxbUru5x/iVJ49DG0doy/Vp0wCC5zjvDabdfEqmlTxTSMlDZ8dSMeb9h+mNHw8g4DUNmoY68Smqw7TDtFK0meq0LZ5oMkZDXz7yups1t0kdfZIf4VczjYPQWimWj2X+zwIDR25qhU91Wi46My7nc14taPI23UMZXRvmdDCr3ANJG4GgDSRuK0LNJG4jQDqSNxWgDSUuK0AaalxGgDTUFsAaagrQJpoC2ANNAWwJppWI0CaaAtgTTSsFgTTQFsHTrPax9NriGVLl9uEO9GSWTwJJSOMW1JrNafMFhBpoitAmmpcWwJpoXFaBNNS4LHejUuCxa0FYL0VY9l7iwbmjEmBrMHkNq85J8DpbLQvafBu3XiXenFjBq2Onrc94jc99P6ylx3Rr2+kt7Rh3/VEdLdKU2vu0w6QSSYj2pzHZjuTRbZRt+0RU7Q6Zg1tLuqw14MZSDBbxAEEboTMwSrueUgC2pQeHkwCHRMYxAOG3EKKXITDOm8T43Nfo7aBUqBhe9snMOIxOyPOCOazNmxyUp4btH0ljbjcSTAzOZR3p6ddmOZ4zpXpWnVBY1jjdzLsB1RKLnc4e3bTGqsKWnM8R6ZxddZIvRhOeyD5zUbOJibdkWH3jV9HjUu+yQDGWoFS74jtSdTDqe06OsYbtKrZmsve44AwXCTnm1/LJXKSS0O5sahZQqU7X0ff9Gelr6Oa+JxIjHWY2q3ep6nVnRhO1zzXR2xNfa7RUaPYogWdh2uGNQ9RHakpyW8bXDI5uyUYy2ico6R7K+ozTugC9wc3WRPUR2Zct6tnHE7oO1bE5u8TVsNkLKbWkQVqpywxSNVKk4wSZFosYdE6jIVuJME6Slqc6knUguIDqSbEI0KdSRxCNAOpI3FaFuppriNCzTUuK0AaaNxWgDTUuK0AaalxHEA01LiuIBpoC4QTTQYriCaaFxMIBppQNAmmgK0CWIAsCWIXFsAaaFwWINNS4tgSxC4tiPRqXBY2dH6WoUG3BPsgRGR2dYgcyvLOE2z0NOtSpK3IwdNaQ9btgLXFrW0yGnKHlpj99zU+FxjY51et+o2nJ5KLt4tfdo07Tb6NVrXU6YvFoe9z/daYB/agzsElJdpl1SrSqJOMeF23oYDiKohoIM7gMsDGecck97HNk8eSKD6pNSKhJu+zh8IGztVsXlkUOTcu2a+htHvIe5kODRej4txjwSyqWNez0ZO7jwPonRxz3UoqCCMDvkKirNJ5HodjcnTtNGZp/QTParOdDWjBoyk/XwRhWvkZdr2SOdR6LgfPdJMLTMC6MYG/ZuWmLPPVE0xVkJZdfEtOe2doO3wTXzFg3HtH1To5fqUQKh9IwgFj8ARdMgGNYMY7lVOphPU7I5zp9t3XB9cix0m0n6tZ31Bi8+xTG2o7BsDXGJ6kIVG2W7ZtG5pOS10XiR0Y0V6tZmUz759t52vdiZOuMB1Jo1bB2OjuaSi9dX4moWq6Nc1XALFdGuQB1JXRrAcRTqSuVURwFupKxVBHAU6knUxHEW6knUxHEW6kjjEcRbqSbGI4izSRxiuIs0kcQriAaSOIRxANNTELhANNS4MIJppWxHEA00LiuIBpoXEwgmmhcGE51HAGRjOAzGMY96XELYWaalxXEE00LgcQTTQuLhBNNC4uEj0alyYTxptLtfh/RcYy72d8zqVct9vWTh1Y991V6saNRxTlzft0i1Z9LFtP0d0EYY4yAM+aWVJN3uGO0NQw2PTdGaln9E+o5wDoLQI90k9upZasZqSSOrsapypud8/YwWWdjjVcD7TXvjWDjhwPYr3JqxzlTjJytrma3Qu0Np1Je4CMjjI2eHnBa6bWRr+HSUJ3lwPomjbWasGA1saiPe2HZGAXOqPCdynWx5ljSdgFemaZMAkTwGMKunXwyuGtFVIuLPG9MOjbmtNRo/uqdMzthrcOuVu2faoyy4nJ23Y8sS0SNXRvQljaZbUxlrctTgAJHnUkntyvkaKWw04xs+KN7Rujm2encn2QSZOob9kDuVM9oxyNtKMaUMK0PNaNadI2v1gg+q2YltEHKpV11OAwP6d60znuYYeLMNJ/qq29f7Y6d759fc9gaaoVY6mIEsVirBxAliujWGTALVdGsG5Baro1w3ALFcqxLC3U1bGuK4i3UlaqyEcRbqSsVYVwFupJlVEcRZpJt6I4AGkjvRXAWaSO9FcADSR3ouAWaSO9EcATSQ3ojiAaSG8FwgGkhvBcIJpIbwVxANJDeCuIJpIbwVxBNNDGK4gmmpjFcQTTQxi4SPRqYwWPntQhcxnNlbgTU1DYO3M+dyMUrBnllyFlI9RBlCsWnBPF3VmPCbg7o0dGW1tMPDmB1+cZiJ+4B6klSi5Zpl9Gsop3WpWp1QDwKfBcWM0mepq6evUAyYcB7Lm5jbIGogfXUsq2fDO/A6b2hbvJ5ljo30neH3aj8C4SCdk5zlntSbRssXG8UGhtjf7mex0zpOlX9XszXia9Wm584RRpkVXTsvXWtG28uVTpThim1on5vI0V6qnhguL9FmerbTBxGIKxY7GnGeD01bn6Srmw2N0UG//ACa7con3GHWDB/NwBnqUorZob2rrwXXS8TBVqvaJbuD7PF/RHs7BoxlCm2lSbdYwQB9TtJzJ3rnyrynJyepuhaEVGOiGmkiqhYpi3U1aqg6kKdTVsag6kLcxWxqDpgFqtVQZMAhWqqNcEhWKqEEhWqqQAtTqsCwBanVYVoAsTKsLhAcxMqwrQssTKsK4g3d23PeIR3pW4XFuYjvQOIBYjvRHEA01N6I4gFim8FaALFN4I4gFim8FaALVN4I0AWqYxWgS1TGLYEtUxiNA3VMYD5o3PcMeSyyOVG1wCUgrdzkyAECnTyIWIETITJ3LGhBAlRK7Kwg4p2mwptE0HGcMOCRXYY6m5QswqTULmtgACcoAzk6yZJ4qp9jI6NOippzbSsaNn6Q2q0tFjFf0dBxDX1SDN3WJGMHZhM44LNLZqUHvcN5LgBVZ1ngT7PM+y9HdDUbLQbSoNhmc/E9xiXOOsn+mC83tFedSbc9TdCKgsMTQdTVOIsUhT2JlIsTKVqtAZqcfytJ+y00abqaNLxaX5LFcz7VpMNyZUP7Md+K3UdjlN5zivncZycVezF09JNcPcqD9knHYITz2ScHbFF/NfUeNS/B+R1a2Na28ZG6CCeAKFOjOcsMbeeRa5qKuyvS0ix20cVfPZasO/wACQrRkBX0ixvzHg0ntyTU9nqz5Lxa/2GdeEFnf5JnG3Mi97UfldPXgmVGpiw5eaG38cOLPyYgaUpzBkcQQrf01W11Z+DEW1027O68U17gV9MUmib07hmmhsteTta3iLU27Z4K+K/gUqmn2wC1uOMhxjDVBC0x2Kd+0/IyS+KU2k4rPk8vuUX9IX6mtz3rQtihzZhl8XqcIoijpS0O91oOeN3PiclJ0qEP3O3zJS2zban7I3+RdoW2qYD6XEggdiyzVFftmbqVXaW0p0vF3XsWnVxsPHDxVGLvRqbz0ZxqhDeMDQg2tm0K20+RRvafMXVtbQJJw4E9yMVKTshZ1IRV2JfaWuGDj1YFOsUXmilzhOPZfkY9pruaYD3dZW2CUleyOTtFSdOVlJ/NifX3/ADFHdx5Gb9ZV/sPo6VPx5blXKj/Uvp/EM/8AJ6HWjSZn2QOJx/opCjl2iV9vs7Qt4in6TcREAbwSmVFJ6lEviEmrW9QmaSEYgz1JXRd8h4/EI2zTPCxhx7lmSyuV6IGFFFCHKEORaIclwkOCaKIEFarkClS6RBjSXe8Td2TmhhbzHTvroez0R0hp2Z9J1Jgult0t/GDhjrxOa59XZZVYuMnmdmO0UVhSWVvU+n2HT4cwFzmtJEw3VPELz1bY5wm1GLa5s6cdmTzQNo0uwx/ekRqBAnjAnkmp7PVjd7u/im/wPGhZ2yKla10j8b/1v8VdDfpPsr/rH7F36V8St67S+Z54vceyVe4bT/RL/il9Awow4P1EVLW2Qbz9XxO7hqVkI1nFxwR8l7ssezxTxN+/sgjpWMScOBVa2OcmopZ+K69R5RhGOKTyKlo02QJDhwumf4lspfDruzT/AOyt7My1dopwSkpejv7oUdOTHtAfsnxVn/5jje6v819hVt1FtLF6MRU06R8TT1OnvVsfhsXwa+a+xVP4jGDfaTXg7+5Vq9IHnKBwHitEPhlFPO7MU/i9VrspID+0D9YaVH8Np/xbRF8amv3RTKVr0lf1NA3Ad61UqG74tvvZi2nbt9kopLuS9wLJbGtPtNB46lK9Oc12JWE2TaKVOT3kb/Qvf8VZsbyCx/pav9n5s6b+JbPfJLyRB00NqH6FvUV/FoLQE6Y3pv0RW/i0Rb9LnUQnjsS4lM/iz/jYr1dKPOTgOH3VsNlprVGSr8TrPRpeH5IGk3xnJ3pv00Lla+J1VG2rK9S1Pdm4qyNKEdEZam11an7pENtDhjePOUXTi+Ai2mrF3UmA+oSZKZKysiqpUc3dgoldzlAXOUIcgA5ElzDNlWfCdEgUIUwpEFvs+xK4cgWFPpEauSVpgsAQhZAISuSRDpUU+KIcCopWIcXKOTZB9lr3Tjl5xTxkr9ospzwvM+k9HmNtFFrqTySB7QBJLTliAMAYwWSvWVOXaWXDvPQbNUU4JxkzTboMnNx7fBV/ro8OvUs3K7y7R6NtIxe/n/tVT+IWeUV5fks3cbWbfmRU6NMHxv5/7VbDbZPh6fkioU+b8ylW0CwfE7mPBa4bRKXAD2ejzfmUauiwMnH9Q8FpjK5TKlBaN+ZUqWD8X7w8FdG3L0M04Ln6iH2I7e0J7RKHHv8AUWbC7aeaNolMosU6wnfzCmFFbixbrEd6mFCOLFusp3o4EI4sWaB8z4I4EDCCaR8/0U3YMIJplDAgYEDdO0I4ELgRGO0KYETCiLx3IYBXFEXihhBgRF92xTCDBEH0rtnYhhZMESDWds7ChhYMESPTu3ckcLBhgd6d27l90MLBhgd6w7d561MLJhp8yPWXbvPWhhYMNPmd6y7d561MMiYYcxYeFUbMLIJbEqEwu1wbzD8Q5hC6FuPo6Pe/3Gk7xl1k4BByitWS6Oq6LcPeNL/rUCesCpI60df9P7Ac48zm6IpXS6pXp09gDmVCd0U3lwP7JG2FXKN3bCDEjPD7OCP7qoYzvVRB4XaYu8z1qpwinqS5ZdaLGY/9tVEHVaBjxmj3Qokra+n5Ddcg3WuyEQLIRvNZ5PXkD1QooR4yfkK2+RFO0WbXZ2n9ut9HqzBTf8n6fYF5cjX0DaaTKl+lRLNoFSsARM3TdcCR1pZ0YYbOV/kjbsjnivFNfP8AB7+zaeowJpgHdWtH/cSufLZo3yXojsKpV/t6L7I17LpOzkZP6qs/xMWeVJJ/t9DUo1pZpx8vyMda7MddUftMd/2hWxX/AI+5HCv/AOPr92AX2c5Vnj80AcZDSro24rrzB/mWsV18xT2T7lVrv257gtEIU29PQV1HxVvMq1aNT5m/r+hatMaMOkVTqeBTq2et8s9YPZIV8acDNKpIrVadUZ039VNrv/IE6pxfFef4M06rvp15lSpVIPtMqAf8gd1896sVC+nv+CqVfmhVW1UB8FU8aIZx1uRWz1e7zb+iKJbRFar0Kz7bZjnLM8wHY6vljtTbiqv92KntdJa+wPpLMfj5MJ7iiqdb+vqhHttDpMirRoGBTeXHXfY6mN0HEHs60VTqr90fLMH6qg/5Lzsc3RJd7voidnp6bT1B92UraX7k1/xf0uFVqbyTT/5IU7RdTVQqO/IXPHUWSCip0/7r55e5JTS4MRXsjme/SrN/MHjvTpRl+2SfzRXKtFaqXqV/Z/H2+KbdyKXtFPv6+YBA/HyR3chXXhzYJYPmPL7KbpiOtHmAaQ+bm37I7tiOouZHoBtbyH8qm7YrqIj1be3s8FN2wb0kWU/h5hTdsV1kF6o7YOzxQwMG/id6o75R5/aUwsXfw5k+qu+Tv/mUwdxN9H+3Xkec9VGp3NcPByZ3sHJguBaYOKZXSJiccg7VXY+Dduu+IjJ28jbtKnYlqWV6salmlZ8e/vtz58xAYNvYhgjwZUkuLGOsroBzByOpMqDejJKEoq7WXPgAaZ2Kfp6hVjiRcOxK6M+Q2JEXShuZEugmtKm6ZLlmlZiYwPIeKujs75DLM9Royi1rRiRwBTvZ2+B29mcIxyZqUrU0fGRz/lVT2buNsdogn+5+v2NCjpRkf4h5f7VmnsLb/aa4bZT/ALen4JOkG/PPV/tRjsduA/6uD49eRWtNrGp3YPstMNnsVVK8erfgovtR38j91eqSMzrLpCDpJwwDnjhgO5WbviZp7QtH7fg53Sa4IJBjHL2hnhI+qGPA9TNOdPidZ+nTQfjG0z34IfqactUvIxuVN6SZpN/9QaIIaXVCDrLBA4iZhI57O+Fimbto7+n0PR0NJMq4NFKpOVxwcf3HFFKGqk14/kplOSXai/f2BrUKZmaRE4YXZHUQrIykrWn7mffUXq7eJQq6IoPn2YyzGe2ZV2/qx1sytwpPSSKdbo1Tw/wsd8eCZbVzixHRfB+or+zZAltOQPldI6oOKdbZTKJ7PUZWqaMI/wArXrac1cq8HxMzpVFxYsvqtwaHCNQe9o5ZINU5apDxnVX837lWtXqzJpE9VF09ZE9qRwjwv8mXKrJ6yT8V9iu633TjQA/NTef4aiFmuL9B1JPhF/Noh2lqJ/ymN667f4pCXHb+Xp+B8Cf8PUV69SORaP8A9B9WBMq/eibmPJk+s09s8CzxTqqI6K7/ACGB7Dt5j6SmVTuF3PeGGA6u/wAEd4uQNw+YQs85A8nKOtBag3FQFtHGMJGYvNw/eU3sLXGpbJXqzwU43fXku8rVLZSBIv5bP6rO9tpJmmXwqsnZyh/2/B5sOXJNuI6cduKVuwurLVcXyBgCM8Jz196jVy15lmjZWXRIExjnmoOoqwXqzRkDGwEwjHs6B0VuALvRj5h54LTHaJIzyow7yWCmc3HkE/6p/wBfX8Cbhf29Bnq9LXUgflHiFHtUeMSfp3/Ya2wUpxqBuv2mkD91xPYhvoPgM9nqLK5aslgaThVpn/rD+JgTKpBdfkshSmnn16HobFo4RDX0zubVpTyLpR3kXx9GdSlJR4+31ZoHRlQDFjuotjscpeL4m6NRd/p9xbrKR8B7f5kMJaprq4h1I/K7l4hMokxrpfgQ+gDm3937JsLF7D1S8vwKfQbs7CjhkC1Ll7mHp2lUAJpEBsYgTe3wq6satuyc/bE0r09PU8sQVzZU5vU5GK5F0pN3Ml0dBT4Zcg3L2jLQ9jgGguEzAzB2jYVooOaySyLKdRp2R6b/AInWz9JVP5qjj2ELYqaWiLKmCWsb/JfYvN6R18JExvu9gbHYmjTiuBiqbNQl/G3hl+BzOkVTXTH6h/KmwIzS2KC/a35l+h0gvC68AD/mD6NQ3K1XsUvZ5x0fqXKekacf4gne4GOEhI6TvoI1US/I5tvpke809Uz+kpd07iuUrZoIimQPZYdsXR3wRwQ7aerBiXIS6yUXfA0bmlxI3+9CfHNcevIGT4FWtoSg7WRxcO+AE++qcvT8hul1+CnaOidnd7tXqc3Lra4z1BTet/uh6/gsU7aS9DOrdCmxLXsP5XPH8TQp/ibtZrruZYq0+fXzKFXok8CQTG2Wlv6phRxpf2aLI1pPhcT/AGXtHwiptwa44bcEHCPCp6oO+X9SpUsVZmJrEDiZ6hrKWopU1nM17NQlXWKMbR5/RcW/AVa7XUcG0y9zjliSQJ18e5YalST1OpbdJUqer6z6svUp1a7WkgZDJVXRXOrCMmo6DH0WwSYEdWqU7ZkcUVqgaPdM+f6oOQrtwGWek98NYC5xJPKNaaEZS0LKVKdV4YK7L/oy0w4Fp2EQo4tajzpypvDNNPvCQFJzzUCR6JvyjkjdkshdSxsOo9RPcklHFqDDEB1ibEXnQMpgxwwwQwtcQtXVmyKVjc33Kue4juKKxIkYtaMF1krH451+85HNaAw1OZpaFdWpYX4GYLXEEHwUUpF9JSWrPUWHTBiKj3HeQ13ge9aadeC/cmW4qyeTTNGkDV/w3U37og8s1pjVpPiWKtU4xQm0WWq3NgVywvRh37/qUal4Zt7U+EXf9xUtLA4FpGfnWo43VhJ1FJWZ52voZwmC2NUzMb4CzugzmyoNPIpmyHW3vVLpdxXZoU6zmYu96rdPuJZmrZbJdGIx2haYwUVYujZIfhv5/ZEbEjhU48/spdiuSO9PvKGJitpkG0HahiYuRHrJUxsVxiS22HaOQ8FN4+YrhF8BzNJvGTo6vspvObK3ST4D6em3j4h+n7JsceL9yt7OuXsPp9ISDPszuB+qbFBrNlb2fkhzOkY1gcf6hG8HxEezyLLekTDi4CBic8teRUeBK9yQ2WpOVorrmee6R9Ixah6NpuU2mfaJN6NxyXOq1YyyidvZKcaVJwxZvV9y4K6vrrzE9HdLVKUsY8OpGSWObLWugw5s4sM7InWlpOzumPHY6e0SzeS1ysU7bpW86SS84yScJ3bks6t3maZ7VThaEFkvLrvM6paXHLDVhnGxVOVzHKvKWgTWt1tJ5qWHjGFs0/URUqEmSg3czAoAH2a1upmWmFZCrKGhdSrTpu8TXodJHHCsxtRu8YjfitMdqv8AuVzpR+LTn2a8VJeBLq1J+NMkT8JnDcCUGoyziZ6kKU+1Sy7uXzOaJVdmUYXyJhQlmQoAguKhLsD0w1hSwMQbazVLMZTQ5tYbeaFh1NcxgfvHYgOpBiodo7QoNifM0LLp60U/dqYDUSHDkQURlVkv9l9vSsnCpRa7eIB7/orI1ZR4jb9cV15gDTdneTepVGRhmCDvA8VdHapXzQjlTbzViDVs75u1LuGF4dmB8yrP1ZXKMXoGbFTPu1GHrHir4bRTlxMdRuLzT8itX0YQf6K1K/Eo/URK9SzD5e0+Cbdk38Su6l/9YPWUrpg3q5iXYf5I7fFVuHcTGuYl1WP8kcvukeXAGJcxTrSP9IcvukcucSfMWbW3/THJ3ilxx5C2fM42tvyN/e8VMcXwJZ8zvWG/I3m7+ZTFDkTtcwhXZ/pN/U7xQvDkDt8yfTU/9Hk9yN4cgdvmNp02uF4UnhoME38BzCjwa2NVHZNpqxxxXZva/Aq2i1sEspNvXokug5ZCRqGzvWKUoqTw8TqKpCnDdUu03q+uBSMNxcGk6h9gq3biVPDBXmkLdajdIAAnZsS3KXtDwuKViuAhYoSGMYdQULYwksx49IMLvcjmXXqrKxUhKYzoUIExkmJhNGKfEaKTdhrrM4YiCN2PYrN245rMsdGSWJZ+A+naGRgMdc4hWqcC6NWnbJZ+gfpWuEABp3Ej6wmvGWmQ2OE1ZKz8bFZtoe10hxBCoc5Repn3tSErptM3LBb6dVp9KwX262+zfG+Na1UnCou0szp0KtDaI3qx7S5ZX8uJNVlMiWOI2tdgW/QhCdJfxfyZVV2em1ipN+D1RTqtxE7+sYwR+lUO6eZjlBx1BNIajr89yOIRoE0jqKNxbMC64KWJZgmuRmSg2kS7DFc60bExBen4qWDiGCDr+iA2RJZx6ipcFjmiMnEKBXiX7Hb3MwvSOsK+jtDp5WuiqrRjUzepoMtzXfGRxxW1bZSeuRmlsk1pmEROTmnkrFXpvRoqdKcdYsW+zu2JtRLpFd9I/KlaDiXMU5n4SlcSXFlg2FLhQLsA027+SGCIMUgDRZ5CG7iTHIE0mbe9Lu4B3kx1ksIqOgGAMScYA86krjBGzYtmrbXVwQ04vglz/HEVpy3ggWej7jcD+I6524rFWq37MTv7bWioLZdn/ate98THc0sGwnV9Ss+iObJOmhBKGpnbb1JaJUCk27IsspAce5MjVGmo+I99pDRDM9Z2blC2VZQVoalJ1Yk5nmVMRidWTeoCS5WSQmkuIXzISgCvlOpsbEw2Qcx1p1aWo0WpaoB7YKSSwsWSsznPJzQcm9QOTep1N5aZGaMG07oMJOLui9UJqe1MFrdWta321c2SvWWLRpFajaCMPOz6rOnfIyxm9C+x96NWE88fqhxGJDupOgHEo2IKYcTKICwADqQG1AdQClwOKEObCYSxweVLEucysSgsw3CvIkuTJ2qEO9K4a0LImJodTtLtqFraDXvqWqdtftTKrUjpJiOjTlrFFhlrOsA+dysW11F3iPY6b0uhzKgPw9qeO2t6xElsFldS9C02wg61pjUxcDFOLg7XFvsA2phbld9lCFiXM+3WlwPoGm6DEkZkxJPbG5c7aKjxWPT0m6VONCnliSbfFtq/4XLxZmWipc9loAjXrKzWsU1pqk8EEVCZOKGpku5PMhgkhAMY3aRoGmGDDM61a44Te4RpZLXmBTpA5pUJCCeoh0AwoUStF2Bw2I2EyfA//9k=') no-repeat center center/cover;
            height: 100vh; position: relative;
            display: flex; align-items: center;
            justify-content: center; text-align: center; color: white;
        }
        .overlay {
            position: absolute; top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
        }
        .hero-content {
            position: relative; z-index: 2;
        }
        .hero-content h1 {
            font-size: 50px; margin-bottom: 20px;
        }
        .hero-content p {
            font-size: 20px; margin-bottom: 30px;
        }
        .hero-content a {
            padding: 12px 25px; background: #00ccff;
            color: white; border-radius: 8px;
            text-decoration: none; margin: 0 10px;
        }
        .hero-content a:hover { background: #0099cc; }
        
        .hero-buttons .btn {
		    background-color: #00cfff;  /* Blue background */
		    color: white;              /* White text */
		    border: none;
		    padding: 12px 24px;
		    font-size: 16px;
		    border-radius: 6px;
		    cursor: pointer;
		    text-decoration: none;     /* For links */
		    margin: 5px;
		    display: inline-block;
		    transition: background 0.3s ease;
		}
		
		.hero-buttons .btn:hover {
		    background-color: #0099cc; /* Darker blue on hover */
		}
		
		.hero-buttons .btn-secondary {
		    background-color: #00cfff; /* Keep same style */
		}
        .btn {
		    background-color: green;  
		    color: white;              
		    border: none;
		    padding: 10px 20px;
		    font-size: 15px;
		    border-radius: 6px;
		    cursor: pointer;
		    text-decoration: none;
		    display: inline-block;
		    transition: background 0.3s ease;
		}
		
		.btn:hover {
		    background-color: #0099cc; 
		}
        

        section {
            padding: 80px 20px;
            max-width: 1000px;
            margin: auto;
            text-align: center;
        }

        section h2 { font-size: 32px; margin-bottom: 20px; }
        section p { font-size: 18px; line-height: 1.6; }

        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
        }
        th {
            background: #00ccff;
            color: white;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: #222;
            color: #ccc;
        }

        @media (max-width: 768px) {
            nav { flex-direction: column; align-items: flex-start; }
            nav ul { flex-direction: column; width: 100%; gap: 10px; }
        }
    </style>
</head>
<body>
	<!-- Navbar -->
	<nav>
	    <div class="logo">EventReg</div>
	    <ul>
	        <li><a href="#hero">Home</a></li>
	        <li><a href="#events">Events</a></li>
	        <li><a href="#about">About</a></li>
	        <li><a href="#contact">Contact</a></li>
	    </ul>
	    
	</nav>
	
	<!-- Hero Section -->
	<div class="hero" id="hero">
	    <div class="overlay"></div>
	    <div class="hero-content">
	        <h1>Welcome to Event Registration System</h1>
	        <p>Register and manage your events with ease</p>
	
	        <div class="hero-buttons">
			    <form action="registerPage" method="get" style="display:inline;">
			        <button type="submit" class="btn">Register Now</button>
			    </form>
			    
			    <a href="#events" class="btn">Browse Events</a>
			</div>
	
	    </div>
	</div>
	
	<!-- Events Section -->
	<section id="events">
	    <h2>Upcoming Events</h2>
	    <p>Register for an event by clicking the button.</p>
	
	    <table border="1" cellpadding="5">
	        <tr>
	            <th>ID</th>
	            <th>Name</th>
	            <th>Date</th>
	            <th>Location</th>
	            <th>Register</th>
	        </tr>
	        <%
	            if (eventsList != null && !eventsList.isEmpty()) {
	                for (Event ev : eventsList) {
	        %>
	                    <tr>
	                        <td><%= ev.getId() %></td>
	                        <td><%= ev.getEventName() %></td>
	                        <td><%= ev.getEventDate() %></td>
	                        <td><%= ev.getLocation() %></td>
	                        <td>
							    <form action="registerPage" method="get">
							        <button type="submit" class="btn">Register Now</button>
							    </form>
							</td>
	
	                    </tr>
	        <%
	                }
	            } else {
	        %>
	                <tr>
	                    <td colspan="5">No events available at the moment.</td>
	                </tr>
	        <%
	            }
	        %>
	    </table>
	</section>
	
	<!-- About Section -->
	<section id="about">
	    <h2>About Us</h2>
	    <p>
	        EventReg is a simple and intuitive platform designed to make event registration seamless and hassle-free.
	        Whether you're an organizer or a participant, our system helps you manage everything efficiently.
	    </p>
	</section>
	
	<!-- Contact Section -->
	<section id="contact">
	    <h2>Contact Us</h2>
	    <p>We'd love to hear from you! Fill out the form below.</p>
	    <form action="contactSubmit" method="post" style="max-width: 500px; margin: 30px auto; text-align: left;">
	        <label for="name">Name:</label><br>
	        <input type="text" id="name" name="name" required style="width: 100%; padding: 10px; margin: 10px 0;"><br>
	
	        <label for="email">Email:</label><br>
	        <input type="email" id="email" name="email" required style="width: 100%; padding: 10px; margin: 10px 0;"><br>
	
	        <label for="message">Message:</label><br>
	        <textarea id="message" name="message" rows="5" required style="width: 100%; padding: 10px; margin: 10px 0;"></textarea><br>
	
	        <button type="submit" style="background-color: #00ccff; color: white; padding: 12px 20px; border: none; border-radius: 6px; cursor: pointer;">
	            Send Message
	        </button>
	    </form>
	</section>
		
	<!-- Footer -->
	<footer>
	    &copy; 2025 EventReg. All Rights Reserved.
	</footer>
</body>
</html>
