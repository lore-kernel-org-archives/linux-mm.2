Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41891606A697
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kspi12D5
Received: by kanga.kvack.org (Postfix)
	id 4D6096B05D4; Fri, 11 Dec 2026 14:14:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AC556B05D5; Fri, 11 Dec 2026 14:14:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E88F6B05D6; Fri, 11 Dec 2026 14:14:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17A286B05D4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:14:46 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E2E98A88FF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:44 +0000 (UTC)
X-FDA: 85532654088.16.CDC1DD4
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1CC451C0016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kspi12D5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3oUscawUKCAoz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=3oUscawUKCAoz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016483;
	b=Xiu0DdN5IhaMgz27XkfQr/OJHMb3nb6YWXzQR+fDcjszig7GprGkOBYKY5AySLocYwvBq6
	daxxdQCq86sH7uJDOuwuEveCDy5LhHZVNpekWxqY+SNqvr5juI+5Y3NgdoGV9CUZPE7YUY
	hAffbP4xtJrcgkJdEHIw0K6yjZGiIEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Yefqb8nzn77navGspQej3rBj1uIcYJ9N2P5NVOCMOrk=;
	b=JpEYnvFwiUddkIgvg/3mGlenjNwJCIQZ1ppIwHV03V+T86F8ncbBOpTIGfwv99Svh+pZ41
	gSv5qI2pF6pnX/y8k6zXGvnp0mf2pG7BriMcJNg70B9+Y8xhCc7sFDhFLkOy4riieo6UNu
	3RMgmtK5vssr0amIFLrl4/khE3DsfcU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kspi12D5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3oUscawUKCAoz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=3oUscawUKCAoz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso919357a12.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016482; x=1797621282; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yefqb8nzn77navGspQej3rBj1uIcYJ9N2P5NVOCMOrk=;
        b=kspi12D5D1yKPJzovcEAKlZpEJVlqEFStbAeainDouIe9L/093PuVGmNjnB8OpDKIU
         p+7TXYyALAMzifYOi2l/7ZER5GZ6EfQSrTyQgyxoCmpiF5VwIdikEpNozYFKUrE+MXdX
         mdpg5LurB1VuDTno37eRgdSkPAL580GDsZmf8pjbR76EmUV95QcOvOUQY/SKYVq6gdw0
         Tf5XaIN1ZYQzx5QcMjEZG1scqnbd8U1e9P3umdrjDf0FosrxoZtEp13lYjh+AxQdnbC9
         HR9mYEKsRlW9vut2gxB5mLmrG5aTbbIMs/MMAaqc5DuNCS2jR8kyAlkjTkIMYte9CRNd
         QW7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016482; x=1797621282;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yefqb8nzn77navGspQej3rBj1uIcYJ9N2P5NVOCMOrk=;
        b=RNBImUQ3qeQUNBINsgq5BzbyskIGZ2w9HCRHdMskw7o+HdjmyrA3utfIjigtedYZqu
         wY7yiPPycA8ONAOsYYkSS711EF7b8xZLBWngPoNPhJyAU84tIZCv1+vzG5uGrAgCJ0Dl
         jfVwreRX3Uxa4NH+LY4qEWu6uuB0/3IZ9p64+Z+oT/O74mcRhxXuuqQ+czJBURGIOoC/
         /C0nFCCQUCnDw2AikOi6LEui+1EtZZT3GxG2ZRh41If0Xx0LB5SLgerChJK6VRACOFp6
         6JLgRVpfXSGGBc8ESLprnIa0B2vaXIzNGSYQHEXKWqJkzdR5AMesfT5Qz+x52v4ZpsnY
         MqEA==
X-Forwarded-Encrypted: i=1; AL+hErHdtA6mU7EYcxHb+ssAGgEn2xQiNhnWSd1IT3mRs5XsW5nKuOO/g7hDv164FJ9I8rEy0TH9UmZCUA==@kvack.org
X-Gm-Message-State: AB4q+uFWx6yPOslfwAi/7mvPI/13Vum7fT+U5ji8V2WBsCvLOYmAaIiI
	RRwUPd3EJurIXIhwW3W0gZv/RaKxisdfNzsRdCurKB5Ols2xSTii0cXG8tR0hRBB5E5CKYXRWd3
	jfQ==
X-Received: from ejbcw3.prod.google.com ([2002:a17:906:c783:b0:c55:865d:94c9])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:86a2:b0:c52:1643:f81c
 with SMTP id a640c23a62f3a-c55e9da1603mr21105566b.5.1797016481448; Fri, 11
 Dec 2026 11:14:41 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:18 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAItLHGsC/4WRTW7DIBBGrxKxLhUzBmyy6j2qLACPXVTbuOBYr
 aLcvSRxlSxadYUG6b1vfk4sUwqU2X53YonWkEOcSoFPO+bf7NQTD22pGQrUAFjzd5vtxOcYciy
 P7Slz30nXKO9qITUr4JyoC59X6evhVif6OBb3cvu8q0vSj7ggfKRxjnHgibId54E4WaXBWdKau
 v0K7LGtjUXRbE1dDGsiOwzRc2gdeYHYClB/kSAeyOO0DbWON4OUle7a2hmr4F9DnJcw3tPRgEX
 lQXWaNtbZTNzHcQzLfqdJNA1UoEGZClsjK9mWPGdq8mhEI50io71il/29hbzE9HW9UXFdFrhND r+dYwUuuHao0QJJj91LH2M/0HMJZ4fz+fwN13tGf/UBAAA=
X-Change-Id: 20261127-kasan-poison-pages-cf4b85cb7046
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
Subject: [PATCH v2 0/4] kasan: introduce page-granularity poisoning API
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1CC451C0016
X-Stat-Signature: rdat9wgtjrqafzmkazyk5z4dowgdn6qp
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797016482-226969
X-HE-Meta: U2FsdGVkX1/TxEsu0ne8gvf8QMrBklj7aOxhvUZ4mbxH7d+0jwmCGDLQOXECpn+HUkBjghMLujPqJ20TmzxjJy511IgwlxInwql8OeI/3cVZAgfzkDASBEa1RZTvrjBJCYAW28Y7puE8y46xgYeTPJ/R4jxhZNk6NxmZYkZFw04zkJBOSKiy50BQTdXeuLKtZExcNwdCNK+d9pmqYfFip68mTQQEjGPekb7vmTF1wcmsekleMLNb1wAk8ch8M+4q3Yob8yppTwfSTnvASvIw5O6qjfI0CKg7gct0EN5S0Hagkf9x0ljKHIf2ZUJbjmfGDCTxSaTt0WXv1SxUsPrMZyahP49LkREZvEifsRIOF+Q44LdgvXWAik7QqwBOQBezuVVqLEoO7y2Ez53XXTUwDo+z9CxBE6Gk7X1pcZB2+qz4cLSFF6gWT9Hn/H6N94bjbvElp/kbxGGruUFXuILSeUODt54se1UpNJM+W2FmpvrZDT4Oapx6bf/qXOnSUdSkF7HKiihQme2PQ1MyPdNoCE/ILvyKQ/t6W95UtCswf4CsXMN70Ps4z8Fdoy39Q+NJq+5lFiR/k4T+wGuGSx/LPAVZyeg8wT+2S6YFQePQazJfzO//mRswWWbKohhhQUUVaVsvL3sgu6/QjtNaBfafO4dmEQBJjf/X/ehrmn23to4jv9l1+bzhg/4sd+9VJZmnF327zAq4NCLYQgbZn+iUyU0l6YPgEWlUdghRQt3uPXg0qRNtITzTO8jStTfU4GGS1HaQK4kujtwObf3r2WFbrVFOwa2m53KoSLv3FBcj4V58rXj7eowSaQoVN0m4bk4n2tC3k9hCmBS/zoZMATOvC2xjtDWK86ObcsitWYGQsiaPE3X+PyJUdOD4iIXuHcydimttZwVuXMqUZUtvhLk8z4BvpKsdi7Yscgaj1MJymebDtTtxsRfnccKU3f8TcddxXhbZJ/wVqEj4arOtvue
 MfwVz2Ox
 nuzpJEcdrQdf6QwAZKfkcXzuHznHaZg0+04X0XI+lLxcZVlRuKLPprolMpNyeg3btw2NdzPT9hLyjiVxIrbaQo/fK8cZXdXf3X3F9PZLjBP3FMb+RcLwSNvcxj1G22YvuVjNPvZIYbNqzOzilxzJofytZpvwR8qNz7WuQxF83QGHVmQ3YZqmWyTJJhBJr/z4yriopjbzLdDe0JxadVMBvZQ92GCkGy6Tz3Jy41So90pwyysYg7p5/DYTW8ld7bJ88fa2tLxUGAWC/boZcZhqkPIuDgeRSi+v6YVbZuktJ2YWI49tE4W511drKYmX/DxCn6FaiMQtN7OxWzdoyCOamya6aYWq3ivgL8l+ClW8z+gLjbV0lO1gjIDu6WCzHIrk/6/L2OWWy3GWhHz3TUhU1jLwibiOlWhid/CS0qkXMlPw7B/Z2jCCrdasKCtddEwpacqRcEvBYO1+mKPNVAuY9q+i9wCu2nHPsbYwMIZP7odCWT1nDyGOHhfZaGmNze5nDXdgxcpkqYby3HWW/IodmVIiTepCqsQimJxupi0AL9JnzWx4YMzawjHJneB1ilTmGBkUMeEEtoHTRHYG0PKkzIeNljv1PMDFISMNRXp0viyJdTyzDL4zbxdNUKg6EPIKLvRM0bDM1J0XRmv4eLPOy5UwF77ehIfk2XqEOcD71H1v8/4FsIF+qCX2aEBEyGbIym12R3F1igz1ou1Xb7f6GUCuoi9utsEdYLCi+JloZlfDk1TrpU8sY2C0ebweCSYIjvxnvdoNMDy+rZLSOox1euOhc/cjKJioRR7Ydf22OFpFxnew+iImG4Lr9Ua/U/4Fs5xVtPLqynJak0JnRvYiDkFqHd2Hwy4isk723Tv3bcykZ+hONvUxJ8VK+zyoUWuk+vPQ6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on the mempool fix [1] and the __kasan_vrealloc() refactor [4],
 itself dependent on other fixes [5] [6])

This series aims to improve the performance of KASAN_HW_TAGS by taking
advantage of page-granularity tagging routines which arm64 must support
to service userspace MTE. It introduces the kasan_[un]poison_pages() API
analogous to the existing kasan_[un]poison() but which operates on page
aligned ranges, a common use-case in KASAN.

As *_pages() calls are backed by the pre-existing poisoning API when not
supported by the architecture (or outside of HW_TAGS), no functional
changes are expected outside of HW_TAGS+arm64 i.e. MTE.

For now, this series adds all of the necessary piping to enable KASAN to
use the MTE page tagging routines, but does not yet connect the two, as
the routines are being simultaneously introduced [2] and optimized [3] on
the arm64 side. A later commit will bridge this gap.

To motivate this change, here are the speedups I measure (see [3] for
methodology) when comparing tagging (and clearing) one warm page with
the optimized page tagging routines, compared to hw_set_mem_tag_range():

 (cache=3Dwarm)    kasan_poison*(init=3Dfalse)    kasan_poison*(init=3Dtrue=
)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[SoC:CPU]Model      DZP=3D0         DZP=3D1         DZP=3D0         DZP=3D1
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[G3:3]A510       1.17-1.22x      1.33x         1.14x          1.33x
[G4:3]A520         1.16x         1.58x         1.15x          1.40x
[G5:1]A520       1.12-1.15x    1.21-1.22x    1.08-1.13x     1.36-1.37x
[G3:7]A715       1.25-1.28x      4.17x       1.22-1.37x       4.17x
[G4:6]A720       1.29-1.37x      4.32x       1.36-1.57x       4.32x
[G5:4]A725       1.33-1.52x    4.27-4.31x    1.42-1.56x     4.26-4.30x
[G5:6]A725       1.42-1.57x    4.21-4.27x    1.43-1.49x     4.22-4.26x
[G6:1]C1-Pro     1.14-1.22x    3.63-3.93x    1.14-1.21x     3.79-3.95x
[G6:5]C1-Pro     1.21-1.24x    3.89-3.91x    1.13-1.20x     3.90-3.91x
[G3:8]X3         1.23-1.24x    4.20-4.25x    1.24-1.25x     4.20-4.22x
[G4:7]X4         1.26-1.30x      4.25x       1.36-1.37x       7.74x
[G5:7]X4         1.27-1.32x    4.23-4.25x    1.36-1.37x     7.73-7.74x
[G6:6]C1-Ultra   1.49-1.50x     26.66x       1.49-1.59x    26.65-26.66x
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

As the page functions are out-of-line (a branch being likely negligible
when poisoning a page or more), this also has the added side-effect of
shrinking the callers. Using bloat-o-meter on defconfig + KASAN_HW_TAGS:

  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
         Function                        Clang 21          GCC 15
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  __kasan_poison_pages                 204->104 -49%    252->128  -49%
  __kasan_poison_slab                  304->208 -32%    348->196  -44%
  __kasan_mempool_poison_pages         368->264 -28%    432->336  -22%
  __kasan_mempool_poison_object        368->380  +3%    616->512  -17%
  unpoison_page_alloc                  332->280 -16%    416->280  -33%
  __kasan_unpoison_vmalloc             772->920 +19%    916->1016 +11%
  __kasan_unpoison_new_object                    +0%    156->172  +10%
  __kasan_mempool_unpoison_object              =3D +0%    680->688   +1%
  kasan_poison                           (inlined)              -
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

and unpoison_page_alloc gets inlined into __kasan_mempool_unpoison_pages
by Clang. The increase in *_vmalloc() is the result of the last commit
of this series, which splits whole pages to kasan_unpoison_pages() while
leaving any sub-page tail to kasan_unpoison().

[1]: https://lore.kernel.org/linux-mm/20261201-fix-mempool-resample-v1-1-79=
bdf0278f68@google.com
[2]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com
[3]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-optim-v1-0-=
322b9e4096c7@google.com
[4]: https://lore.kernel.org/all/20261211-kasan-optim-vrealloc-v1-0-68e5ef3=
71b1c@google.com
[5]: https://lore.kernel.org/all/20261211-kasan-fix-unpoison-vmalloc-v1-0-e=
d7a0adbd1cd@google.com
[6]: https://lore.kernel.org/all/20261211-kasan-fix-vrealloc-v1-0-609635090=
743@google.com

---
Changes in v2:
- Rename the helper to poison_page_redzone(), as Andrey recommended
- Drop the PAGE_ALIGNED() check in __kasan_unpoison_vmalloc() since the
  parent series [4] now removes the only non-page-aligned caller.
- Link to v1: https://lore.kernel.org/r/20261201-kasan-poison-pages-v1-0-6b=
262a1e4c2f@google.com

---
Pierre-Cl=C3=A9ment Tosi (4):
      kasan: rename kasan_[un]poison_pages() as hooks
      kasan: add page-granularity (un)poison helpers
      kasan: factor out __kasan_unpoison_vmalloc redzone
      kasan: unpoison vmalloc with page-granularity

 include/linux/kasan.h | 24 +++++++++++-----------
 mm/kasan/common.c     | 27 +++++++++++++------------
 mm/kasan/hw_tags.c    | 32 ++++++++++++++++++++---------
 mm/kasan/kasan.h      | 56 +++++++++++++++++++++++++++++++++++++++++++++++=
++++
 mm/page_alloc.c       |  6 +++---
 5 files changed, 108 insertions(+), 37 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261127-kasan-poison-pages-cf4b85cb7046
prerequisite-change-id: 20261127-fix-mempool-resample-ea561bae66ef:v1
prerequisite-patch-id: 8a69d42122d2f974d453d4c71dca7859b4a41c7c
prerequisite-change-id: 20261208-kasan-fix-vrealloc-1dbec022d015:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-change-id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-patch-id: 86731ab96f62280cb6679499dcb9d1faf28ee7be
prerequisite-patch-id: 954ac20083eb325bf20db6781b808859321b95ef
prerequisite-patch-id: e262535378b888c696b738dc90125a805300c61f
prerequisite-patch-id: 8759d9b27c7f09d2b354ba73ec7dfba1eb91d4d3
prerequisite-patch-id: f095873f0c94dda30c3c6275d94ccae244194b4d
prerequisite-change-id: 20261210-kasan-optim-vrealloc-291a25c15f6e:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-patch-id: 86731ab96f62280cb6679499dcb9d1faf28ee7be
prerequisite-patch-id: 954ac20083eb325bf20db6781b808859321b95ef
prerequisite-patch-id: e262535378b888c696b738dc90125a805300c61f
prerequisite-patch-id: 8759d9b27c7f09d2b354ba73ec7dfba1eb91d4d3
prerequisite-patch-id: f095873f0c94dda30c3c6275d94ccae244194b4d
prerequisite-patch-id: a3eccb84020f9ed35d64c16a58cab5a87a6575ff
prerequisite-patch-id: 343c72dbbb6e017f0d7507fb95086c357f38e0ff
prerequisite-patch-id: c239de57dc2c455a956d030df69de55ab1afa9c1
prerequisite-patch-id: bb7c09a5c1cae5cf5ca766bdd1dcd16e0c2cbb8c

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


