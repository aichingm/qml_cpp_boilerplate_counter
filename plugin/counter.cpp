#include "counter.h"

#include <QDebug>
#include <QObject>

Counter::Counter(QObject* parent) : QObject(parent), m_value(0) {}

Counter::~Counter() = default;

int Counter::value() const { return m_value; }

void Counter::setValue(int value) {
    if (value != m_value) {
        m_value = value;
        Q_EMIT valueChanged();
    }
}

void Counter::increment() {
    setValue(m_value + 1);
    qDebug() << "increment to " << m_value;
    Q_EMIT valueChanged();
}
