#pragma once

#include <qqmlintegration.h>

#include <QObject>

class Counter : public QObject {
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(int value READ value WRITE setValue NOTIFY valueChanged)

   public:
    explicit Counter(QObject* parent = nullptr);
    ~Counter() override;

    int value() const;
    void setValue(int value);
    Q_INVOKABLE void increment();

   Q_SIGNALS:
    void valueChanged();

   private:
    int m_value;
};
