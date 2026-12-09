Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D880B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtV69Ka
Received: by kanga.kvack.org (Postfix)
	id E7C916B05B0; Wed,  9 Dec 2026 05:02:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2AFC6B05B1; Wed,  9 Dec 2026 05:02:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D193D6B05B4; Wed,  9 Dec 2026 05:02:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 682596B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:02:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0CD7112032C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:02:03 +0000 (UTC)
X-FDA: 85524003726.09.386BCF6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 26612A000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:02:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BXtV69Ka;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796810521;
	b=oV+jfd8yhUgVcQRsIMuqX+GBNWl4QoljZ0MRllgUaoVVUFi+HhM3BS4dk9K25ljZ6VwgJN
	T8cGaT5oTzmwuxHcc17EQwEhyQQxXpe5rt9anjaPJTCa9SVafyuXMDAlGcTR/R/l6h2yc+
	bLWTkhry3fPsLo3M8NCGtsY4bnwMAH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796810521;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vHHgVo46Mpl6yFMpYiAv/MHOz1ElvhTo+poiDK6LaeU=;
	b=a580nHow8IffK/riHOx1kuFdRiOvamF/iCrEMwa4DPSMzkdfRE1e90bUft8wfS2iGqqJUT
	9WYnnhCb1C/qmSFRVTNyDq2hIlI2PKT9Tt/Sznr7IeWvPt8cViBkORMRFmSn3OumITQUTk
	WdWOdz2wksC5Qw7BL1utT45lTydRxEE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BXtV69Ka;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A601D45555
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:01:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DBB31F00A1E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810519;
	bh=vHHgVo46Mpl6yFMpYiAv/MHOz1ElvhTo+poiDK6LaeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BXtV69Ka5mBhMe6h0BaNpIb3vmWZTUjRGZQa8WYiHjxnEaNO+XBtqONX7cayNUJ9k
	 yOP8UM6+FeFjAG0UDbMmvZrZEcNtHJViuQfs756Ai9nO2GnYuN1MgxMbsNiH4uZwrJ
	 7fYdlFa1uREijdtybeHhQTRaXpi/wt3A/TfpcXKnEDJdIcFPOYdLvRQeTfplhjGk6y
	 0xODTGNyPjIYkP2JXCHjtrH1bIPWM+4rDE4RjR5KzFYkcmHKJQANvLlCGwxjbsMONr
	 UOPiC0hC5ICDle89lcCJurg7jyNFO5WJDm1VvTZvPqn3pOisKf1EvH1TNKMtL7qSp5
	 VZ/aE+J8dVJFQ==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9495c633eb5so49662885a.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 02:01:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPxLvLJQFBtBIikJq6ysF8w23zC108uW1WzGjz+V/KzRfaMxc0s5hc8262oKTgTGvBYzt1htIBMA==@kvack.org
X-Gm-Message-State: AB4q+uFDTlcIzEDNjoYVcrZW/zvMZV3KLajS0YXBxyzGWMjQn3c3l69e
	UpSL9g/NnBct/Oc6BPXGTFpSK4Bgzhi4Pq1556GzaBqWpvz0ktAZBYDj11N4RfdXInMVNM6iQLn
	NJNlDBeo1bNYtApxVWff8QOLsYRRIEio=
X-Received: by 2002:a05:6214:1c0c:b0:91e:8a0b:c2ca with SMTP id
 6a1803df08f44-923c3726d86mr26419016d6.58.1796810518752; Wed, 09 Dec 2026
 02:01:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
In-Reply-To: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 18:01:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
X-Gm-Features: Aa3M54rYNPUiNSRqQjKci4ZrfwJkgoI6pvOJdtdygoar9xqN4ujxI3boMIt4XDA
Message-ID: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 26612A000C
X-Rspamd-Server: rspam03
X-Stat-Signature: u1gs4byfm1eioxo8bmebbqcr6bnp13am
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796810521-652751
X-HE-Meta: U2FsdGVkX18iLSuPL2165aGD6uPXWGy0kziupqSoanQP/rAcxy6ydTBj8kOPaOVuLFL0i8hs5oO52gujxri1ExIFsgdD2TithCJTci43FdorXkGm7084ANHW+VssM71DFDlNM7FGo70vqJJASax+bszuCl+AOutYkRM26JLjRN7SNRdP+/sg+D/NYMlvsYKkit/vb7Em09lbvO9nouXEgtk3gRO7tffESwzDGO2/gZxF1Px7rqP1UA8hb2lz9SY2DORFttqj4X3fkIXqTvhom7KQnRYxvPo/e6OxaHJoBtLDMFTmyiR/gD0Puet75l/2xDZONMZa/uC3S7SmZBW6tDZV4QxGYd4rfLSnJ8un3PYJupx0xc3uwGn+lbT9MJSxKf51eXMgqoj6l9vn7PM8mkudxH4gSOY4vaNdWEMm6DyjCa6Yikbkdb/qWW54wZAuX1dndKt5PLC9mYfmruTIGLMx1DQbiDLcKEAim2ds/K4B6IXc2O98T8zcYCMT5Aq3JpnLKCI3VWPRxVFjV1a2Sq0/P63eq+LWvdMx/TuK2sLT3p+COrgGexokz5+VBrqa81igTDHrQjvuc3jTIxwEDIE/0zW4sxJeRMj4ma904xOWclLoXBPa0PnXff6wl7WRw25NZSfB7tsS9qWcosWZLB97hgeQHmM+E8hbWx1yQcIPVBP5F6nr+XJtSNOUk6mUSrZRB2mpIBkUtHRL7jkWgjhtQqHoJehmj1Jb5gGy5slSsTTrDPe31D5BOSU1O+Q+4NcFc2FipX3Wdcxvhw6eca2BbHZoHePbj2edkSo4o7HZdvfayq0zI09W0Q1hryH9rBN6ZYcRKcO29qChTumJpzt6UECGyzBpAM8M24+LJyJNTtOXbMKecJPGRk1oK8cr3KmmCa5I7aOrF6nwG9tnMpZvo9WKzJdkdXwJTPffqdF3Em908C25ZGNfaloaSpir2Xwgl5GbTL+Lfwjr95z
 O9eKOEab
 j7vosFVzf0YFXOpNRHir/1GKxEjevPVys/gw/qfW+1wpyt8GjlTnGq3xYxL/CEBlw7k0ObeHhTEKKsOXRXmlCOx6opZfAjjtKk7yAOVbv2N6nbAy72rw83q2PUPYMoP8wZoP3jIgSw0HG39BHAAe2q9CDsJ64Z1k898EP84d4VI/xVKvz47cqIuWTAUPadTY4IeZwp/enky/NUXiaAkYUdH1nupG87gP3S8FevCsJP66YH09veL69UlGZa/SMfbnP2qTaVyV1gJzphspTM2/F9uRa+sx9QznK757A0iqVNuS+dfPOeAYwiCMuTTKEm32vkAZpM+jzDHckgaRCdKBhzUFxAKGG85XfgR+2AYzHHsmpXiNVqSF73gEsKFlDqlGme/KtR8yeEPM3mtZbfYGyUxTmd9JE598Xjhk1QwzU7WPjayjJmM1jpJINKXa0fCTz3x0TUhoI/76NjVtGVuTUpfIQISAv2loMUKLsGoFmfJy/TXCiJaXrXB/ygnnis9+jyZU4FyzkUZ2UZJlPH8gXcLrNrA3kAr1TCUg7olD1Rz8MbE3cota0fsAcYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:43=E2=80=AFPM Baolin Wang
<baolin.wang@linux.alibaba.com> wrote:
>
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line. Instead, they can only be configured through
> the top-level 'shmem_enabled' interface now.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation to make this clear.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linu=
x.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.

Yes, I vividly recall your original patch:

https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.178970=
1677.git.baolin.wang@linux.alibaba.com/

Glad to see it come back to life after nearly three months. :-)

Reviewed-by: Barry Song <baohua@kernel.org>

>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.al=
ibaba.com/

