# Enterprise POS Dashboard UI Specification

## Role

You are a senior product designer, senior frontend architect, and enterprise SaaS engineer.

Your responsibility is to design and implement a premium POS (Point of Sale) web application.

The final product must look like a modern enterprise SaaS product used by real businesses.

---

# Design Goals

* Extremely clean.
* Minimal.
* Spacious.
* Professional.
* Enterprise-grade.
* Calm visual appearance.
* Strong hierarchy.
* Pixel-perfect alignment.
* Consistent spacing.
* Highly maintainable code.

The design should feel premium and trustworthy.

---

# Visual Style

The application should feel:

* Airy
* Elegant
* Spacious
* Professional
* Business-oriented
* Trustworthy

Avoid crowded interfaces.

Every section must have enough whitespace.

---

# Design Inspiration

Take inspiration from:

* Stripe Dashboard
* Linear
* Shopify Admin
* Notion
* Vercel Dashboard

Do not copy them.

Only adopt:

* spacing
* hierarchy
* cleanliness
* professionalism

---

# Color System

## Background

Page Background:
`#FCFCFD`

Secondary Background:
`#F8FAFC`

Card Surface:
`#FFFFFF`

Glass Surface:
`rgba(255,255,255,0.75)`

---

## Borders

Border:
`#EAECF0`

Divider:
`#F2F4F7`

---

## Text

Primary:
`#101828`

Secondary:
`#667085`

Muted:
`#98A2B3`

---

## Actions

Primary:
`#344054`

Hover:
`#1D2939`

Success:
`#12B76A`

Danger:
`#F04438`

Warning:
`#F79009`

Information:
`#2E90FA`

---

# Glassmorphism

Use extremely subtle glass effects.

Allowed:

```css
background: rgba(255,255,255,0.75);
backdrop-filter: blur(8px);
border: 1px solid rgba(255,255,255,0.3);
```

Allowed only on:

* Sidebar
* Header
* Dropdown
* Modal

Never use:

* Heavy blur
* Neon
* Colored glass
* Large transparency

---

# Layout Rules

| Property      | Value  |
| ------------- | ------ |
| Max Width     | 1600px |
| Sidebar Width | 260px  |
| Header Height | 72px   |
| Page Padding  | 24px   |
| Section Gap   | 32px   |
| Card Gap      | 24px   |
| Card Padding  | 24px   |
| Border Radius | 16px   |

---

# Spacing System

Use only:

* 4px
* 8px
* 16px
* 24px
* 32px
* 40px
* 48px

Never use random values.

---

# Typography

Font Family:

```text
Inter
```

| Type       | Size |
| ---------- | ---- |
| H1         | 32px |
| H2         | 28px |
| H3         | 24px |
| H4         | 20px |
| Body Large | 16px |
| Body       | 14px |
| Small      | 12px |

Line height:

```text
150%
```

---

# Shadow System

Small:

```css
0 1px 2px rgba(16,24,40,0.05)
```

Medium:

```css
0 2px 8px rgba(16,24,40,0.06)
```

Large:

```css
0 8px 24px rgba(16,24,40,0.08)
```

Prefer borders instead of shadows.

---

# Sidebar

Requirements:

* Fixed position.
* Glass effect.
* Soft border.
* Minimal icons.
* Smooth hover.

Sections:

* Dashboard
* POS
* Orders
* Products
* Categories
* Customers
* Suppliers
* Inventory
* Reports
* Transactions
* Employees
* Settings

Menu item:

* Height: 44px
* Radius: 12px
* Gap: 8px

---

# Header

Contains:

* Search
* Notifications
* Quick actions
* User profile

Rules:

* Sticky.
* White surface.
* Bottom border.
* Minimal shadow.

---

# Dashboard Cards

Cards:

* Revenue
* Sales
* Orders
* Customers

Rules:

* Equal height.
* Proper alignment.
* Large values.
* Small descriptions.
* Responsive layout.

---

# Tables

Requirements:

* Sticky header.
* Hover state.
* Horizontal scroll.
* Fixed row height.
* Responsive.

Actions:

* View
* Edit
* Delete

---

# Forms

Input height:

```text
48px
```

Rules:

* Border only.
* No shadows.
* Focus border:
  `#344054`

Spacing:

```text
16px
```

Buttons:

* Primary
* Secondary
* Danger

---

# POS Screen

Left Side:

* Product grid
* Search
* Categories

Right Side:

* Cart
* Quantity
* Discount
* Tax
* Total
* Checkout

Cart must remain sticky.

---

# Responsive Breakpoints

| Device  | Width       |
| ------- | ----------- |
| Desktop | 1440px+     |
| Laptop  | 1200px+     |
| Tablet  | 768px+      |
| Mobile  | Below 768px |

Rules:

* Sidebar drawer on mobile.
* Cards: 4 → 2 → 1.
* Tables scroll horizontally.
* No overflow.
* No layout breaking.

---

# Layout Safety Rules

* No component may overflow.
* Equal card heights.
* Responsive charts.
* Responsive tables.
* Proper text truncation.
* Buttons never overflow.
* Images use object-fit.

---

# Loading States

Every module must provide:

* Skeleton cards.
* Skeleton tables.
* Skeleton charts.

Avoid loading spinners.

---

# Empty States

Every page must support:

* No products.
* No orders.
* No reports.
* No customers.

Include:

* Illustration.
* Description.
* Action button.

---

# Scrollbar

```css
width: 6px;
background: transparent;
thumb: #D0D5DD;
hover: #98A2B3;
```

---

# Accessibility

* Keyboard navigation.
* Focus states.
* ARIA labels.
* Screen reader support.
* WCAG AA contrast.

---

# CSS Architecture

```text
styles/

├── variables.css
├── reset.css
├── typography.css
├── layout.css
├── utilities.css
├── animations.css

components/
│
├── sidebar.css
├── header.css
├── card.css
├── button.css
├── table.css
├── form.css
├── modal.css

pages/
│
├── dashboard.css
├── pos.css
├── products.css
├── orders.css
```

---

# CSS Rules

Use:

* CSS Variables
* Flexbox
* CSS Grid
* Media Queries

Avoid:

* !important
* Inline styles
* Random spacing
* Random colors
* Deep selector nesting

---

# Forbidden

Never use:

* Tailwind CSS
* Bootstrap
* Material UI
* Ant Design
* DaisyUI
* Chakra UI
* Shadcn UI
* Bulma
* Framer Motion
* GSAP
* Any UI framework
* Any CSS framework

All styles must be handcrafted.

---

# Animations

Only use:

* Fade
* Scale
* Hover lift

Duration:

```text
200ms–300ms
```

Only native CSS transitions.

---

# Code Quality

* Reusable components.
* Semantic HTML.
* Maintainable code.
* Clean architecture.
* Production-ready structure.
* No duplicate code.

---

# Development Workflow

Before writing code:

1. Create design tokens.
2. Create layout wireframes.
3. Create component architecture.
4. Create responsive strategy.
5. Build shared components.
6. Implement pages individually.

---

# Final Goal

The final UI should feel like:

* Premium SaaS software.
* Enterprise POS platform.
* Modern business dashboard.
* Minimal and elegant.
* Production-ready.

The entire application must be built using custom CSS only.

No third-party CSS framework or UI library is allowed.
