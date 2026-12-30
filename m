Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75FA2606A69B
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RdReTiyF
Received: by kanga.kvack.org (Postfix)
	id 65DF36B05B0; Wed, 30 Dec 2026 14:16:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E70A6B05B1; Wed, 30 Dec 2026 14:16:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D56F6B05B2; Wed, 30 Dec 2026 14:16:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 271B96B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:16:40 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8F35A40BB4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:16:39 +0000 (UTC)
X-FDA: 85601606118.23.55795A0
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf21.hostedemail.com (Postfix) with ESMTP id E1AAD1C0016
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:16:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RdReTiyF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3lFg1awgKCHsqhdmsidrfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--rientjes.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3lFg1awgKCHsqhdmsidrfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--rientjes.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798658198;
	b=k3j+H+4r7spL9usYAb4nLX5cNCqOgy+EE+6VS1DhG/4C+7wRwkora3C9njmq4BzE8Gxwv7
	3I2iayt80x3pejog42EpRAcJd/8feE7sooe/79HZU1zUoANHq20lF8RAPKh85xzOO9KFUj
	uj5WKUQwME8/V/cmDZ7M+EIFkQ8HQdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798658198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qYxcYrisjmIhVzjVnKNQUcNA+FdcpIqF8OEcDhvgLs0=;
	b=LKv1tcfNxNqyFGfOkulho7zKu4X/09ih/y0Z5NYq07f2P4qhRv6j2YGcyHMe6oubwy9wqp
	zQa/gr4NIww8X80VnqBcLL5aamcS0wQ9Vg9t6WC2EIfRXRovan+SNxVrpiSg/UVYQrtyHP
	lcUPXcgTG7hcW1xdERN+jUNvemvz0wc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RdReTiyF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3lFg1awgKCHsqhdmsidrfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--rientjes.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3lFg1awgKCHsqhdmsidrfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--rientjes.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86883731599so657661a34.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658197; x=1799262997; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qYxcYrisjmIhVzjVnKNQUcNA+FdcpIqF8OEcDhvgLs0=;
        b=RdReTiyFdxSQFicSpGVFLgdyh2lO/tN6IsM0crl0SIbu/JJbkRcyV8wq9nL91mykfA
         PET92cQrQ9gF1qz5AaupPo2FFvjMb1nlOy3CrDwEG+nOyMo4uaq966NhayJTiDvbP73f
         BjzMDKUml4hlAvyox8w3b04YB7fUBY3CBpR9QufJH/G3PXI8YDmBzIPPrUC0s4fQb/gi
         MD95caO35isB+8o4oRRy1GXfBHm3DeqQ7/z14wq/R15Ps2DcYl09O3JVQG6Kn9AOB0vP
         DIl7cWMk47jONEKmLPCWVhnFZaq+xym+2pieOiceQ8yNUjfJf/J/FrbX/7+EqfX674kF
         QG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658197; x=1799262997;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYxcYrisjmIhVzjVnKNQUcNA+FdcpIqF8OEcDhvgLs0=;
        b=D0n4WQ/9u7BRJVqt6xxdFNOOEdH+oCJ72GokTruL1PlpZ/BbeF2XwfDLzZT0nGubrO
         jiFgKce9z6qGq4dUMHMxymNUCik9Y8mGcPi9R4EssbXXReaH4/5vDIxP5jDtCW32lt1o
         HlnaIrn0nhCpLSV/+XHLDfvg9i0WVy4AYZXGJ1c2/4Cz7p4Klqiof4ksKIN4em9qUR/t
         AqtNVfnfSDiXQbDY/0NRejcO6eDWeXqZzVEMrbYVNlFmWJZg75jP5bfhgrJB/qp9DL80
         TMfA5yeTXDdhTQh85Vqg4OKBdP+HgU90H6P3MBrzYGMUKawlr2DIgkmL5kwoB1Qz8ZOi
         gZLw==
X-Forwarded-Encrypted: i=1; AL+hErH5hCYkS0V/M4jk94u13jwDgsoikBfSXwFyMXph+DtemfwLWx36tvWFbuv+8uCuDFsm8X/VTEm13g==@kvack.org
X-Gm-Message-State: AB4q+uGc0sikSDbQugl0QyoV0fAx43wWFS1iAnzYvuQTS1HRl3K01VpZ
	tB+ilC2osRHoWKnIOZJpD82iGdPEN6cmJs7KmKadqc+SkH3a9TNtprJUY/1Mcv6N6BJYjlhKre8
	0NJDHX49PeRepyw==
X-Received: from jaqy20.prod.google.com ([2002:a02:ce94:0:b0:624:3efa:b1f9])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3c4c:b0:583:50ec:bb21 with SMTP id 5614622812f47-5899c4c01e1mr27004274b6e.22.1798658196463;
 Wed, 30 Dec 2026 11:16:36 -0800 (PST)
Date: Wed, 30 Dec 2026 11:16:31 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230191633.796421-1-rientjes@google.com>
Subject: [patch v6 0/2] mm: kunit: complete the 2009 mm test suite trifecta
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: cso6fy453enp4jsjyhmr1ui8sgisbwo5
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E1AAD1C0016
X-HE-Tag: 1798658197-186261
X-HE-Meta: U2FsdGVkX1/Ak6meCzDsgR0nxYvH7wU0IHjzToV1cKclq9nxaZX2iP98oLYhpkiJBNEyYylXUUYFuyG9Jk4OdKU/irHu0+zzf/Mqrt+42+w5k2T849QYQ6MQWncDqRsGY8q3RNzeWCz2qGaNSyalkxSQ3CjEXBap68XBuzJTWB+wJaM52TyCMQd6eZM1ZuIEpmdhwiDGtKN5ZHepI2RU+vs4q0qljgEdja+j/xSWDD4GRCBExYOQDl14/MRpYDQ6xKli0rDZySq8JueGQwQEwjSsIQOm4wajb80DDCD5V2NXeE4qw9YRHdxU0crO6Cc9CcEUuR75KicE95SUEmWkqgTT/XbDTftJRC+QGsZIsR7G500KRCxX6agxiZjicPrV9FB5Ow/d37hx81qgHa6uP1kh/VeuB7lJzpvSHT+1iT6fGUDdxgBZLq110BGv4+Itm8WNX88w8qN+qMr82Nm+o4P0SuNgiHQSKIHrf0zp6wSTZ/Qz09f+gCfoH8H6GjRjFvp/f2HmMC7ctKBxfVZBH79YA+3DiSv0+bwZdTpgH2/BIsTQjn80eri0n0yP9BFyoVS+p/0wtNS5A4mLQUZtiw0z0RsUn1JsmiqdWAitzICEXf4/YQFpbHKSL0XGW8vHGsm3yqgsq2b86MpOs0+P8llOnQRoozGripKtRoOxaocyeaBC3041Frv3FvfYaCX3vUalLZIMZVUkVhZC3h1M/znqwWx++Zg+pQqYDEvL6fajS3j/mZXXm+4BM5Cw+NHbeD9h/qaB5kKcIw1LTOvaTxugVWG+UIYZ1JqHtUqUCqa1Xrx3ENt1KWzX/NH0Bos7neaRB3/AvYiWjrMndYb/g6VrMTgwALR40VN6FWAaPP0K2jSI/NBuwFGogzqnMBQVBABLGir3gc/Kmtaa7UApbdnC7Mj+i4QgM/PKdrzIduK3qFeM8yVh9Vj1+0FFQFrQC4nFIeqXlXdN5f9JROv
 IDyr0AVJ
 +gPIFLbTWaxzYTIQRH9IDEOk7JWbafMqj+tZtxCNdahEwigPvf0OZ4m/eDLhF6/iVZlwkwl9VRc/cHY+34c2eNm3wAfTUkODAhIby40s/+jNctMhsNzxa5XpkbsWLK0ZNMCVd6l47AgyR/bmUZTzAw0YMVk4opxy0PoHtvzSZ+aaCi312uSqvALTi3/TnULAs8bYcFpPEUfqX9X5g8kS82An5vxoYcihJ+iW0ohWrs4FtF5zHu6Q7xsWpNLPTijafwJKlbCj9K/h8Q7FktNrMUvhAPa7UKEkSutR5p4FXHyufMbYFgXm6EHghMDkNot4nLsapbrNlQMDBfE1XHKj9oNnfKXuw80GcUru9+I/Qzv02lcPGKekvvgOoHUvlDHwgMQjSKcq/RFDlEyvAeHxqfr7K5iTw0CD3PVDie9BgG9Aw5OHr+vTLQz0UqMZkshhuLetev6ulnIMcnMeeSWOUXAUwbQoPHftnEtLIkVTNlnUSFTaG8aWD7fj/lvfKVRIuoBDgrNX1Abip1gdXolAeu/29tHmErOglEcvT2a9X9mDB6w0Z3DxF43YIrKwyk76EPJb1rqOV5cq7EhTS05om5bMmpVkakWzb6a4WUjsl6eRv8F0z2xmIqBf3OqNtQkF0bFqEMDuYSzOyDYZ7+Dtz3eSsBy1X7ryyY+2iyI5/DfZ+b8kae6D1PacAKXqD9Adc3hz8rBjri/ZubiV+xJDPw8r/mJz+HwKXnCIOKFECx7yUmJCc9EHpe6w00cJFV49iYt6kEaSnSy8nLAVhRmhvTLHQ/neeXjUFK1vjrwEObBq45ynCMIt8eFRal2C/xFMXhgUZ65KFNRphekzJkEA4fJOcKnqXu/UqLBDq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up to the vmstat kunit test landed in Linus's tree:

commit 1b07018f09a2b666bd74b69dffbf87fed7c97327
Author: Christoph Lameter <cl@gentwo.org>
Date:   Wed Nov 4 17:53:29 2026 -0800

    mm: vmstat_kunit: add synthetic benchmark for mm stats

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.

Christoph Lameter (2):
  mm: page_alloc_bench: add synthetic benchmark for the page allocator
  mm: slab_bench: add synthetic benchmark for the slab allocator

 MAINTAINERS                 |   4 +
 mm/Kconfig                  |  31 +++
 mm/Makefile                 |   2 +
 mm/tests/bench.h            | 239 ++++++++++++++++++++
 mm/tests/page_alloc_bench.c | 310 +++++++++++++++++++++++++
 mm/tests/slab_bench.c       | 438 ++++++++++++++++++++++++++++++++++++
 6 files changed, 1024 insertions(+)
 create mode 100644 mm/tests/bench.h
 create mode 100644 mm/tests/page_alloc_bench.c
 create mode 100644 mm/tests/slab_bench.c


