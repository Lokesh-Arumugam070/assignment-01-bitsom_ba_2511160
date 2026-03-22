OP1)db.students.insertMany([
    {
        'product_id': 'P001',
        'product_name': 'Laptop',
        'category': 'Electronics',
        'unit_price': 55000,
        'warranty': {
            'period': 12,
            'from': 'Lenovo'
        },
        'tag': ['office', 'student', 'highly preferred']
    },

    {
        'product_id': 'P004',
        'product_name': 'Notebook',
        'category': 'Stationary',
        'unit_price': 120,
        'quantity': 4,
        'order_value': 480
    },

   {
		'product_id':'P010',
		'product_name':'Desk',
		'category':'Furniture',
		'unit_price':22000,
		'tag':['office','student','highly preffered'],
		'date':'2024-06-22'
	}

])


OP2)db.students.find({
  unit_price: { $gt: 20000 }
})

OP3)db.students.find({
    date: {
    $lt: ISODate("2025-01-01")
  }
})


OP4)db.students.updateOne(
  { product_name: 'Laptop' },
  { $set: { discount_percent: 15 } }
)

OP5)db.products.createIndex({ category: 1 })
##Reason is faster performance, filtering is easy,less time for execution and while using two queries together it is useful


OP3)db.students.find({
    date: {
    $lt: ISODate("2025-01-01")
  }
})