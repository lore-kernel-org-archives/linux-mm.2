Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61053606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1zSX+UA
Received: by kanga.kvack.org (Postfix)
	id 580556B05B5; Wed,  2 Dec 2026 16:15:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5312A6B05BE; Wed,  2 Dec 2026 16:15:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 447316B05BF; Wed,  2 Dec 2026 16:15:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 236BE6B05B5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:15:20 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B20DAA8029
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:19 +0000 (UTC)
X-FDA: 85500298758.07.F649A08
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id B1666140010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D1zSX+UA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246117;
	b=ngbGWuWm92rv2tfFQv041G4Z8J+QylS1+ERMYeI8o1vqB49fDfDQ8I5IhajK1hulzN7uOW
	0XZnK3G049d5yrujq4nBGRzWoLpTAQgRj853THhaFDmDIV0n4/nhah4rSEbNHoWgoH83ZL
	cr3BA5swUypp5j+5E4aEW6FUhcvGWfw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Ok65UTlnZnXyH3jzWyODMyw+g0GaDAjkaUIYAu7zB0=;
	b=22SE+vSmH5EerLXuoKR8ANuwmH5nictyGU0yESKGTuJS6B7uSMkKiRsiFdlWrL4B/ZsUBE
	sVLQmDasJ95BMAE4/yBKMnFwDTvBksHoKAAK2USWNnr4k8FAAmTVEyqggIRh527xkRW4eT
	OqEs6ah1XD31pCfeWGkK59zkZu04Wy4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D1zSX+UA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D19D345546
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58851F00899
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246116;
	bh=+Ok65UTlnZnXyH3jzWyODMyw+g0GaDAjkaUIYAu7zB0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D1zSX+UA8UbHhnL7h/OzdCQkw/v583XqZkXuVpDAd+EaChlvQ00bl7mTK3NqXEnE/
	 jv8kh8fPSX/pn9gat5P6ZWbDSR+ugeRORPXxI/Byi3EUhV0ZhaQqRnnKurCCzlqS8D
	 jLbpd2fxAf3ZpH5cUYEq7zLoALqbx2OQ+1LYB+oM5flGRjXoaa3XF3DhniOWMRH3i+
	 wwYVeXQLkEFwv89wtL4c8vmqZuGQic4xySdbL7pUUxw/3p4u94He+ojEdTEyn4jWAs
	 cQkTaZmegkO59QSM+MViYYR+tyqTt5M+3Q5aRLYBCzFZ4hrmtL72tTrjFHum9L0b9m
	 nOfoItH/WPjPQ==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so1435968785a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:15:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHN3DvR792Zo44Z7mVJvOcjMMSdA5a4OwInEaFfxhvQxc/zMzZ5X6MVVqjjz6RCzvWbkyqP2UMOUA==@kvack.org
X-Gm-Message-State: APuU4Z/6i9hcQkIPhsqP0IXbCtaVlLMSB5vHSO86wu4ixEoLW4L7fIOy
	9F0OTACSNFlGzT1WVv3G7J+c5A6UeerAEEqc37yCIJcgdy/IH8aulcJrKw3+iogEKIUkbjvrOuu
	kACoshJvO3lDFXUiiAAPbtrE6syB9dRQ=
X-Received: by 2002:a05:620a:28d5:b0:949:6d4d:2396 with SMTP id
 af79cd13be357-949ba9c6ac4mr7314034985a.27.1796246116105; Wed, 02 Dec 2026
 13:15:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202135055.5703-1-hanchuanhua@xiaomi.com>
In-Reply-To: <20261202135055.5703-1-hanchuanhua@xiaomi.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 05:15:03 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yXHYijD04b59V-HBMbCbGy+rAXP6sLsnmZfYv6i2mJ5Q@mail.gmail.com>
X-Gm-Features: Aa3M54r0FfkfAVa-JEwB3o7v6j1by21EvT_xn7odgiUC7AXH1fSlbdJqiLlylb0
Message-ID: <CAGsJ_4yXHYijD04b59V-HBMbCbGy+rAXP6sLsnmZfYv6i2mJ5Q@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: remove the unused scan_control argument of isolate_folio()
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Stat-Signature: 3cwzk4wnhnpg8784ghjwn78fdpdz84cc
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B1666140010
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796246117-997574
X-HE-Meta: U2FsdGVkX19fz5G5/JKQGeCkqLb+SxK6ywJxp5jaoffeYR9W2PNDAu6+MZgHXEkUX9RJH6r2jzb+qOLagBVmSOat9GrGDbA1sCQCUJg/TtfNIvzmO8VRNLVsbAXw8YtLKvuiIC26QeuvKRjX/spQgqgev6SaW0mZk3gmkBCe9zQevzVZx0SCZ6MtQifQWcSLeb/UJ9mAQLR7DuPlQ91v3BQyCFR/p7jXiaXkxymZ/x931nZtNJN5BzBIWqzEzgnfp3GUPViVGK9pah4D/h4p3XWDFaZS4owkRPS/JilofuWscCP6Ayz+xVXIpooJsk7GagnHcp7DTgoyslaSMYJ1HkGD8EwAIqEevFokKH8UdqCwXMKoHTdDYC5dLdbQff5yPC0Klp1fCct2g3tXP5zAwZvE9KZ3S0WrBrOZWmhRyXw1HTZRUvH6mXowJOkmm+YcEqKweLeQR1UayXqEsQbdKDYZZC+XHtLnypg4iTHWiQzEYZVuthbbt2dA6JR/pRFdszd6q/0UNmTtv85Kvdud1Me5Ei61ZRTQ5q5JbMs1Ag36rpXPWpEJFhTtl8D9acXzuUXu4x4D/tr4q11jdK5mb31oW0qBAXH141DloJu3C6795E1ONmxPkL4slcDY7HM83k2Uno58mZ/aaVaj/wLRl0k87ZnZLIvCqW2TahvignowfXtDygPZIAURYwxN9cK5btaXjQXP97LJpoyzTByq0hhknbevrkLhKUwMSLGUWB05Ho55/mlYxwil46qQJPLgsvBBHgcpN3VMtzsmOdcHwefyHUO+vUIVYyIwFSd89HEsN3D5d+6h2i+3/EmcXbgAVHZFCJu8oe1K/UOTyPvP/z6JqDwv8rU9+ULUm3Ku2aVEViKuKoFPdFCy824ckWfDA5sGeVKtzGSUa0p6dDMKimOtRqSiUN//rpjCSd5jAAux0JveBRJxw8dlyNNlLLn+NhuCsm6uinhOGuBhn61
 qhHCTxHZ
 7BqtEPHRo3X0IJ4O25Xpyl9GO4iFQ+PkWk1u7DoMYMnqp9lKEIg0mE+hNbJdWkCvyJzQUQIAm521OrxThh1UQoy0lIVtXAaXcCKR0hhBe4wcpEeRjn+sOKyPQc/l9q857RlYklWSRrybWV40TVHgQPVzadP2b8oApi1C8cZsyeDqXGrm0TdymKNMern9g+OEdQxDZlBGPx+7xVzZslAyjyCKpDkT7yqi5G6AhfNbEjjyKYFivcFbV/s/EfwXy3P+f/e5Yu23UOV4jVyZ0C5jwy2BAeMGtAK4IaIMWRggtI+Dsd47copIvFhHAd83U1yGm3hWdwtP/fT5o13f+nTAOpPuqp40WuEjceMOia3mxxSGwBnyrlFg4KO1Ye47cvi/eQCvGvIasAa2fkAGjeFxm/SZ7E1pAI3ncyKvsrtWTXsgunNI0HU4GtKHYy4oKC8E+9zpy8LundXBn/A+AVokML2w3+xkkMUjp3Qn72XaH4lKbWls/NZzg8Wf5aY7T6qrJz6GsRR1vTY9a3GoOGzrQKwVPVXRQU3e9y3PdBL4IFUONn9zi1eSJYvvp10byLXENy/3cgd+rGAAZhGGP4II4Qc0QqLhr27e1kCUtjqm0u+spI2ZaPKuDxo9SSBL9Y6qND63z0YnhZzXuPpGIzsPeoqw1Jg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:51=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.c=
om> wrote:
>
> Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
> check upon isolation") removed the sc->gfp_mask check, isolate_folio()
> no longer uses its scan_control argument. Remove it.
>
> No functional change.
>
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> ---

The patch looks correct, but your From address doesn't match your
Signed-off-by. Please send a v2 to fix this.

Feel free to add the following tag in v2:

Reviewed-by: Barry Song <baohua@kernel.org>

