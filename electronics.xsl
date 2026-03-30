<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Electronics Catalog</title>

    <style>
        body {
            font-family: 'Segoe UI', Arial;
            text-align: center;
        }

        h2 {
            margin-top: 20px;
            color: #2c3e50;
        }

        table {
            margin: 30px auto;
            border-collapse: collapse;
            width: 75%;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            background-color: white;
        }

        th {
            background: linear-gradient(to right, #1f4fd1, #4a6cf7);
            color: white;
            padding: 12px;
            font-size: 15px;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        /* ✅ Center alignment */
        th, td {
            text-align: center;
        }

        tr:nth-child(even) {
            background-color: #f8f9fc;
        }

        tr:hover {
            background-color: #eaf1ff;
        }

        td:nth-child(3) {
            color: #16a085;
            font-weight: bold;
        }

        td:nth-child(2) {
            color: #6c5ce7;
        }
    </style>

</head>

<body>

    <h2>🔌 Electronics Catalog</h2>

    <table>
        <tr>
            <th>Product Name</th>
            <th>Brand</th>
            <th>Category</th>
            <th>Price (₹)</th>
        </tr>

        <xsl:for-each select="catalog/product">
            <tr>
                <td><xsl:value-of select="name"/></td>
                <td><xsl:value-of select="brand"/></td>
                <td><xsl:value-of select="category"/></td>
                <td><xsl:value-of select="price"/></td>
            </tr>
        </xsl:for-each>

    </table>

</body>

</html>

</xsl:template>
</xsl:stylesheet>