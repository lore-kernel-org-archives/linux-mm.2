Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81CED606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 16:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLBBMI0B
Received: by kanga.kvack.org (Postfix)
	id 7B7DA6B00EF; Sun,  6 Dec 2026 11:53:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 768356B05B1; Sun,  6 Dec 2026 11:53:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67E036B05B2; Sun,  6 Dec 2026 11:53:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 41CB96B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:53:43 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CC58B807F3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:53:42 +0000 (UTC)
X-FDA: 85514154684.28.247C186
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 415F91C0008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:53:41 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLBBMI0B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796576021;
	b=X2nHYE3EalVOC9iT+jgXEQ4Mu/fERWGSe2v8ThyTCR/cdYIJXMyEJDPOTAlCttlswh4GVN
	zARxeaqqu6ugvyDdZ/o22jVEkNLhNjJv9o/jM3jizr8/8zGBNsiOq7WbtQjJfVtDr5Q+Ll
	AVU4Z2nYvcJFZu8+xyVfeR0RlyXOc80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796576021;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tTOD43ixe99MG8HDVF31LYbiBjFIW7C6ve8NzEqOibs=;
	b=zZp006uMgXjxyo+EX6DwOs1JDS0vHMWukbjQB57mSlwaFnuhXepuq0zucQMUJCFwrbbh7m
	aWSeN5sLgmqUwbKzFsNVs1IuY2USawjBa8iwXMJfH6QPLIyln2e3oEXKqb6q1tAD1FA+kd
	IMsAp4pwHUTR4VEJvZYlzwIJ11NAd6k=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLBBMI0B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B519440C4F;
	Sun,  6 Dec 2026 16:53:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6431F0093B;
	Sun,  6 Dec 2026 16:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576019;
	bh=tTOD43ixe99MG8HDVF31LYbiBjFIW7C6ve8NzEqOibs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLBBMI0BdTqLPMC7Yvg80rnhkJFAecJoLz7/ugeqBHsU+8/yFWUcgP1otbCGMyV8x
	 pKNS5Om7z2tkW5wvRYcXe5uzLlwyCrti2QT6J9pLj8ZKjSdZ64xhBAtmZ6jkn6kLUu
	 tLCdInGRiiiCWcTivIKl/wBs3PdX0P+p74k37Whp7Uk84+kSP1sQAJnCqb0/dMdhtM
	 rb/7ZnxmUoG+CFi9pqboOPzRZFwdYEefxwe26kP22E0QSGGSVcLO/Zz0P6WNi5w0Ta
	 6slQDgrRdcVfpUGM4P1GqISCcdEKOe5p2glKd7s1FqPSAo4Iy+NiASj3lyAGRQLJuU
	 8xhSjGKCoKaKQ==
Message-ID: <sashiko-outbox-252572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
In-Reply-To: <20261205165318.114891-1-azpijr@gmail.com>
References: <20261205165318.114891-1-azpijr@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:53:39 +0000
X-Stat-Signature: 45ds3ge5tgif8nfb1ycf5tu1k34z659z
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 415F91C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796576021-395443
X-HE-Meta: U2FsdGVkX19aCWh8uC94UqFgDu0W5Bu0CBXrVwoEFR3zyrNbJnwnEnaQpgGPWD5e8pXZVWCTRhdEseRkiTWN1JrdsYDURfmcTfobSbPuMSaCw9YT+NSS1atOLtrzvbGiz5p4WyjYL/CEKd7iwlro6aUsNZ9/EYQrQyr5iilcX9Tk2w5322fDiDQ/aFgXks+SX31dKzrr1teOwGG+MHXoCH1TNrxL+gcuubFY+q5MzOxBtXrOmGyBUyvYxz9EHjUwxAlMfuOA0ctks+Y5VoUd4H42fHkMVMymJx75UFc6iJRC1iduGbe8bHundP80KAFC90l4ifqzFipCl++VuI/M1vEbc0mSSfc0tWQ0qejF4s5yN3ioNsyWf6gEDA25yMBb6PRzS1hmfv4zOVqzWptWQ5puTB9EIQxIjbSFfGcJCayvhAQpx4A6k5R96BTtat84rok7gU2t0bamxGzad6Zm6heIlmZeIiv0buxkZ7jpFs3c3AhTobOBgqycLo0NXhZ8DKt/phtQOSQBsQX8PdSWn5HHExuYUF/ueGahJIJURCEKIcuxYnj33BBQZozirTm/KPLcWml0M00Rj8jITIKU7qIpTafNwyZrzF333BB9E1Zl0DQp0nPU9nxsiKI2pxG7i/lcdRXQdOlWFEOZjnHtBAwbHx7QP++g/u1j0gBK8bsTi9HBKs/5q2iOZg03Ds9l0T6Dzg44d08RVLAt3ttdLy1HAW2Z7fIbnvZ/VKy7ujSrlx8p8ZqA/5tiDhYp2kJBJ+OWJ8LUTxmMhSFeM2FE9VJEnlK7i5D/IsPavves+gv9JEwwS00WCcI5qVtrtfXcS4/srBHVf+0QJ4NwLQMfP0tPBf2074/+9E/bqvaZ8riB0lLV8NNF2jOz/pjGh68DmFAlHok5a+qKa3kNK7wVtI/aFhOQh16LRopab8RlTfdraQQea+aonNbs+d5OzYZ9AhtQErNXhIAZFZH055p
 b0C0OfpR
 a3is2PFGy25qoGVLcq/MqtCqkluBtjLctRKe2ZSpe69fiTZ7s4or2uTBwzzJ+UJ4+vPy5tD6TFYryrsFVi4JmVE7MdD/tzJJ14CVa9ERemLMBSQ9gA/de3MdX/eIOCqZBtl/7A9Pfb/PF0LLU0g2qnUXbXJeM9OzoSiM/sjQwshB0o0adqhQcU0shcN5WWonqKRDQ56yTnV+k4gcYOSo4K2p1S9HQqcvObZV/h5SuPL8OaL/2GD5/j9VJis6woLtfWZWYk4IGlFaRu6aIYi6P4Q2fAsm3dgQ6rNTcU5U6PoCwHFnc8HVeaJDR66wTt3drZFryFFqo4wekTfZmk9AoauJxAPjqPH7+itd3qlPgAcOXOk4Kaxl2RniV3n8kCMrTH5FiAqrUMEXe+NEjSrks38Re/gwwuVtXOQB+4yVe5Th/elDprT6bOXAtPWyBoo7yqhFiK7e9SZJXdb5wioKoroL1t7NMim3tCtwBoQjaUTbuTTZxJ18gFkINB+vgHVaSwwbCiN8eShePVTEF3LD48BgwOOX+u3LNKfuZE3pIqqtglUYNV7+K2KqJytIl4V4jhNfbYzndBys02bFv846L+btg2nkp5MbXm+P6V2A7jtlmTfkgoGve6Yn+XqNRM6i0JACaWTIO1x3lrwq955rLJa6d1NxsWGNA5sT8BypnTAiXbFhUCn7NX8QshFlLNR8CWx4uJRI7Md/P9Y55TuNhczdSKslf9VaAGb6YJtQmN5fWLxgcdAS9GBhuf2BAk2w2plV/ZbVPOKa7bQe3ksvSkHkAJy7CWVGRJq7aP6tbQyOFs/+N4DdwW5zcA5Zsra55X/fipTsJ4KU1ebc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/shmem: missing Fixes trailer for locked-folio allocation fix
--

commit cc2192eaabc5aa0956606b222287163494ee4c62
Author: Jose A. Perez de Azpillaga <azpijr@gmail.com>

> mm/shmem: don't allocate the replacement folio with the folio locked
>
> shmem_swapin_folio() allocates the replacement for a swapcache folio in
> the wrong zone while holding the folio lock, usually with __GFP_FS.
>
> The zone check doesn't need the lock, so allocate the replacement before
> locking the folio. The folio can't be split in the meantime, since we
> hold a reference to it.
>
> If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
> after the swap entry checks.
>
> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel=
.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

[Severity: Low]
This fixes a potential deadlock from allocating a replacement folio with
__GFP_FS while holding the folio lock, which was originally introduced when
zone-based replacement was added.  Should this include:

  Fixes: bde05d1ccd51 ("shmem: replace page if mapping excludes its zone")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205165318.1148=
91-1-azpijr@gmail.com?part=3D1

