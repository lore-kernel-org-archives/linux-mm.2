Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B657E606A684
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 12:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=W1cEYNwa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OxAW+SKq
Received: by kanga.kvack.org (Postfix)
	id AA5786B05B0; Thu, 31 Dec 2026 07:53:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A55BB6B05B1; Thu, 31 Dec 2026 07:53:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 944F86B05B2; Thu, 31 Dec 2026 07:53:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 692A76B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:53:11 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DE4CC1C45D1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:53:10 +0000 (UTC)
X-FDA: 85604268540.06.1571DBC
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	by imf27.hostedemail.com (Postfix) with ESMTP id BCB0140007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:53:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kroah.com header.s=fm1 header.b=W1cEYNwa;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b=OxAW+SKq;
	spf=pass (imf27.hostedemail.com: domain of greg@kroah.com designates 103.168.172.140 as permitted sender) smtp.mailfrom=greg@kroah.com;
	dmarc=pass (policy=none) header.from=kroah.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798721588;
	b=Qi1nHFOl1i/8W3x2+nj1Yg2udhn5DJOnR9q/Ho71rF9ymH05ViTBLP9qfWbAelr0zfOqI3
	oKUeeAirLXXfqHSdU/7tkFUmr9CMMRq8dfBJXXEfGx/Ex89PvyPOZixtFYVHoszL8lbd8O
	4S591FfV65/V6irGYSzlKT6kMdGZbG0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798721588;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XBbsOn9RwehK5KtdEx8vJuZwt8DQw/gozDTApNkggO0=;
	b=2NXePeYo8YooK1vat4fsve89bH1+Upgxat7hONhckQxx3fsejU3Dr+/bXjE8taSXteRo3J
	lUowxfh+jqFI2Uqnazznff4uxHdVXnJLsqE4TNRJhccGaJhTm/bRRY15/ayxRQH+j0TtsT
	9doQYtq9haG0KkblceqIvt8QQCSEXFk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kroah.com header.s=fm1 header.b=W1cEYNwa;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b=OxAW+SKq;
	spf=pass (imf27.hostedemail.com: domain of greg@kroah.com designates 103.168.172.140 as permitted sender) smtp.mailfrom=greg@kroah.com;
	dmarc=pass (policy=none) header.from=kroah.com
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailflow.phl.internal (Postfix) with ESMTP id 9B4531380374
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:53:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Thu, 31 Dec 2026 07:53:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798721587; x=1798728787; bh=XBbsOn9Rwe
	hK5KtdEx8vJuZwt8DQw/gozDTApNkggO0=; b=W1cEYNwaQp6OqP9dpaYPpmpfGO
	ZIQ3bsnJ7BUmfCvihDkbRE5UUvI5Kp9Ogsunzgm/hAmPaJxNZVEN9qaHEhWWT6Hl
	8TsqzIi0Pu9Di/7Vq34BZkpWRHR99V9ZYGiKUcdqTK9o26QY627Pt+koOL6UEhVE
	NdXzygshLte+DgdodhUGo4cDbAb1KNTvLengs6oD7KKhiivfcWSm26/qOzYaaesi
	sR4eqLOG9UnGr1Pi/cREWI2q1ngGZWk14ZQ/jRmBfpC8hUS8opx4rLZEckkkA/SB
	+SIBNf/owdSJfPiyyVOyLJ1KZYzNwDMgNrRK59ugXW52usHSCjicMS/qQdiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798721587; x=1798728787; bh=XBbsOn9RwehK5KtdEx8vJuZwt8DQw/gozDT
	ApNkggO0=; b=OxAW+SKq+x1/k4nvajkUufus2sI7BoeCGgZ6TSI99/kksUld+g9
	q4Xsc6ip5XbUhxqyKY9foFhQ/P/00rpBPWZ011orb6cHHCH/rCILNR6NkOtj7bGC
	SoOUNf6x3hKOn39cBG88q1257A9Iqu6HU+aQNlW2/EME8o9Zq0LAcJwLf1H+mL6G
	w4XbkPBAgrOObd/Dj0BuXpjfAJiuvOyM+AKy1oj1S0DZLD4kmMKlhuFo3ox3wY4O
	Nn7bfmj4tV8BMZYFIEUtD2n3iBnjlZbQfgJGAOnEsyVbBeS8fX1MfEK1yVv37IUX
	k1VB6S4fgJ9HFIqvOtWP/zUX9eOlgfcnLFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798721587; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm1:rsa-sha256:iARuoVazEdKE0oejSotF7THSE4iivMn5jiw8UM26fFb5w0c
	Nx8JemB6nWUnN8vz7xKxq7tzVIsCCFgYZJy1tLXzf4sdfEI8ItDh0rU49LoCZRqL
	prf/owP4jcbZrTGgDzydRrW6D0IPdHEFB7g5/re8LKT1rRY8KpJd5gEwumtXUj66
	Grb9J3qBxk1HdizyfNbgEUSpgPE350cMvFJ1zsfcqkGialgT+jJZ3ipBU0hMr1fN
	YJnSc/n/63LFOsdqpCS1ZOydO6D6EZFEzQHaQgrzVM1rpp+shYcc4gJAPTzqTW5W
	uewXBtwKeNEky7j39x3VkzsSsCqdBvfOKJFQb8Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:aYutsHBfhIzmRovmc8DtPfmASsfptAd1pzgkwApDiZQ=:7F08INQmGJmZA1TlO0gjk9Tcb6Y+VzNjIVdU01Kfpx0=;
X-ME-Sender: <xms:MlA2a4WKjuTV-M1pek2fdpIsXC5-_LWlVr5s2aKqCTkjh8OmmjC-5w>
    <xme:MlA2a8f3ooqRcA7t3aOdw5hIiakj8CK9jhZAYASmryokR8GNbwTLfpwPR2lXqS4EA
    eDXBBVgzOkLqPVm3Wi9ekr26uvnvxPEOTZx_jpiGK0y8cksCkyg>
X-ME-Received: <xmr:MlA2a5tQTMZFCu-pdHbDkeoTFvagSUHZqmrzfOrneTpPVlZGMDtAmbOzt6giDQGQeQr3POMoyEuo5Hqy9hMTckFceGcujW4>
X-ME-Proxy-Cause: dmFkZTGYvtq0FhCotvUxWdz9/YxK0Xk7F3U4TwLiX6qcFlihYvLU5s8kIDoEkDys9JVX12
    z+Gk8EfS8OpuQHM61GMYDucrhfAuef3zOFM8wSDJA3Fm5qrrgF4N77dNsnkrixJ+4Qjixb
    d6NMRvNBjk9xvjefn96Ll0Zhgw5r0DP2NC5rlkkdtIid0vl+9ZK5UEaBE8j8hPXtJs+uXR
    f9gUqy5Icn1XPEy0hPdis8EHBMnxU57Wb1xtx69cegZNqqS86oaX8gnEcdAVo27YHz5LGQ
    a6H/vN36bm3ufNHQPZNPgSZwAr4VRlvpzHJaTwuepsuWWdONaVLRQi4YlxHwSNGnBrg9rP
    2ipXWsDxAuSPWuIOHVUFnnJNW/r09i/2c0eFPJ6khP0JQgmhgFYjLs32sVe1SrMgsiRMYT
    nSBWKyeXXWBThXeMNn80q8Pmb2/jxbMq7XgE5qGtJIEDWevUppARufi62jiZvmocf4PWrb
    vNv3udA8ro9LfvpipLkzYFhw2sfkkSyqHGKp2pmZqpBI1eDYPtYCrGFSXpQshLIuGx1t30
    ZgaJX9jBv/pnA95orvQLeIvakWHxgDJAZzLWhM4NTs9ygLodx/HIsCeamitWn2JWVc/FK9
    5hagq+3jdvrBRCzZzCwqKQL2KXHACKu3E/KRJDT6rqaNymuCYHy/fJ+UsFAw
X-ME-Proxy: <xmx:MlA2azhLfp9FkFyk4sqqaWqsRNP5vgUuaRJ0GSwkx7bda6sUnLHmxw>
    <xmx:MlA2a_srgn4AIdosR_NU5UViGJ_DzMLcr9-NOitcB-qVpCcZud1zuw>
    <xmx:MlA2a96BLll5p9GFis2IdaKotQivvAOAOEi6___3sCtd3odBgS0lOA>
    <xmx:MlA2ayt7cxzfmw8f_yb7WSfkdBLrMxvaabV4r26OjY8RQWu9nQVD9A>
    <xmx:M1A2a6pjcauhJhB1v50yyVjU3WwIAchrDK3laTCostmxELEWqa0uemTR>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 07:53:05 -0500 (EST)
Date: Thu, 31 Dec 2026 13:52:53 +0100
From: Greg KH <greg@kroah.com>
To: zhaochunyang <zhaochunyang1@xiaomi.com>
Cc: baohua@kernel.org, stable@vger.kernel.org, akpm@linux-foundation.org,
	david@kernel.org, lorenzo.stoakes@oracle.com,
	Liam.Howlett@oracle.com, vbabka@suse.cz, rppt@kernel.org,
	surenb@google.com, mhocko@suse.com, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm: recheck swap zeromap after swapcache claim
Message-ID: <2026123140-sheep-armed-cbee@gregkh>
References: <20261231104022.165067-1-zhaochunyang1@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231104022.165067-1-zhaochunyang1@xiaomi.com>
X-Rspam-User:
X-Rspamd-Queue-Id: BCB0140007
X-Rspamd-Server: rspam03
X-Stat-Signature: d1di4ary87qkwo4hn6p58rjz1oat3r9c
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798721588-355605
X-HE-Meta: U2FsdGVkX18E75QjaaPhMQw6eMrxgFWSw9kqoe51+QNg5xRJYgV0CXP7hUZRXofeyTS2HysWbxSBdqZoXudZzUoX3Cujc9cVsnn0envmZNVnmh1BqtnSZC4TKlSDVHnGKOEtV+Qh/s0AZKgHNX8wPzwlIwXsZKadw4rUo+4bo5/mKq/0tHADsOlMTS5qd4bLk4o0QmEVxQ8A6MCZXjJrgijF4yxpsJZ4jP9aBX0b/dy67GpLClKTO+WMa5NWInA3YFrX/uge2q5HDF+g84EPX/EzTmNMlI0uuzF9UGkHhbzR8fWpIc5nEBwNC5D0iXKAkmsHtOSlk4An0HylpNOX623ucoEagicDTmIMUAbWfgE1TxwvxIMjgHM3T0HhAfxf8FQmEZP9VRN0skw6DfGEBzDZaCtQpmqcAa2ypwpl4lZyXoZgg7j8lApwm7QUf6VVpgxoV22z+GJXNmTG1w2b7eIGXgbPFImnvDTVUmBpknQfFRBT8vXrLr3qYCIWsX+qJ6zy36VBGyHFO5LzUVBGERT8aDPJ+wRrghZse7e+NNhMiCYF49EmHysluUiLxN8GeqcRxjXkhb11ZkeqP4+IDq/2HOzo8agWHri9fKs5qTrzRPU1unlpIyD/ByOp+MJf+rdTpifrzmRH/gVxtvteGSadNLFAOUDN/Z5zAh4wHPBDZgLY10ycO31LOjgvl+RMrILhsAFuXuNIbRO2lOUMXA2B/U0VF7hQRUReJjdYI449E6vbBGH7z8VUbFgkhcVZTm6qg4fZDucKxMNiBYZ209VFWwaYmwzvkz+tnHYxN4u7+gcMJjKjGRhMOJ0nmtHCD71g1GHg7znoLV0vathXZB19AL84JOo8RKAz563NvubHcNregpE8pDaZa83b3Toiq/PwK1BYjcIJrSnzCjfDBpooYoGodx/1S+UMA1SbQDiY5cAWPuaF11x1URmBk5uQtGMNe4lcSJcc/obW+dQ
 SlNZF7Wt
 jLkd6QJ2p+BblIe7kcFkGQ8yTCljQGzql1Djpe8diRapHz4qus5ovlJKsPN36eGZ5fq2JoY8F6GRmuih0Q3j5gbLaTiVjogB6IFHacb8qidS90d5uaLM21X2YMWkJ+eP0B8TYsnNjoBzERaIPjj8Pbe0YUUznbNuyRlFyrAdEUc1bivrrdNumeq1/8PBSa34SzthhhvNwB/VzDFsm0Umnu7cmRunZrK7yBbXKaC+GORnm85BYkNy1olQi1U5sLKYlcf5yCDsxEEIWerGiBtVtpPqFuVwPQRADjiQRI/IU78o7ywVUvmOWVPGNpBpHAXeOwAKC55b9kNnraMnwiRvA6Pu8qT7AlNzMx4dJYeDJGCfzLltRw1mNfN3NQo/L8ogtfQW2896stEdF5VJo6VhXCuR829QkSE2YcjTK41QO4uDhzAFW5xUS9iLFoSglw6RFgq179zu0u0EKEDHBAuV6rEo4DQEhPvAhiKg44XfQkB+mAVoc6FLdefNcH7EHyPe1WOFQlnkLF4zbOm46GTIjHMLWml9Rp902fTvfd5cbm2Ja9+cELJMagYPBb3lSGJGU5WPJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 06:40:22PM +0800, zhaochunyang wrote:
> #/******?????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????? This e-mail and its attachments contain confidential information from XIAOMI, which is intended only for the person or entity whose address is listed above. Any use of the information contained herein in any way (including, but not limited to, total or partial disclosure, reproduction, or dissemination) by persons other than the intended recipient(s) is prohibited. If you receive this e-mail in error, please notify the sender by phone or email immediately and delete it!******/#
> 

Now deleted.

