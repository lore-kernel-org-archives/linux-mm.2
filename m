Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AEA9606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbdU9Lwg
Received: by kanga.kvack.org (Postfix)
	id 9EF606B05B7; Tue, 15 Dec 2026 15:21:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9784C6B05B8; Tue, 15 Dec 2026 15:21:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83F646B05B9; Tue, 15 Dec 2026 15:21:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5FE3F6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:21:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D492C1607C6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:21:08 +0000 (UTC)
X-FDA: 85547336616.08.D4396D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id EC76B40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IbdU9Lwg;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797366067;
	b=cezpiNZBOD1fMN323jNj5tb4bhfJHxa8imV4EOAj8hNvuPtjo0BS04MGT0erhM1BJM40Nf
	2WVYCXJk9gHFActA1IQ6lgWvm7Xeua8GQK7f8nsUVIaUc2jGqSTk8wrr79O1vQO+6uVYf8
	t5o6iwqxZvTeZH1jakzW7yCS1fl1hLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797366067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HRv9Xw1n/b0yWshDLpvw97jETY5QQEObIcxeKVrrNfQ=;
	b=K+baDNeI7aTHm+vIue1b5rv3Myy3Ctp7zBtN+PMZEdO00RQ4nx+Q7zEsoX9ZnBX0XBwlQa
	U1IIF1No558Z4ozV3DFDR5xOkbEhtbh5mBfiUi3C87+FiBMhlWmdMIJ2+vtiaCHk7ZiLIz
	hRN/cOcTcAkM+i5NsRUIiqv7mlctwHQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IbdU9Lwg;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30B0D44985
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:21:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1299D1F0156A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366066;
	bh=HRv9Xw1n/b0yWshDLpvw97jETY5QQEObIcxeKVrrNfQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IbdU9Lwg4mFBwIcmZmOHU6CRI2CSExy3o0R7fYgOn1oQmvm7xM9TTrE/3FQcgIZp+
	 yFesN1wjR+mb67ymeco1IQvDbI3327qvxo1vqGExSyLV94Lo35gT7q+35B3VShjzjS
	 X/IQGCaHCsFGSIMe6gYxmv8u6oQ4UeWk0R+qcu+OpZZf1PqthazW/KiO53WzyfBW5j
	 FKsSCul578BnhAC8rizJ1CRSC8RMjZaP/7/0Z5NXQf4Os1cxQlb92OdQ105r2bx7Cf
	 88YhuayFoaaW7Wm8X9i7mNS8EwWRqte+lBbo6X5I1WKLZWuMB3uvWV2J/0NO1KNSr9
	 fH2aGuqOMQDdw==
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso586056137.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:21:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXiEPqe/U874m7711d6ENbIi0jrC4SdjcWJfLnB2gHKweh0FidPtSjyuRj52RJyCrYdMD9VXZUOA==@kvack.org
X-Gm-Message-State: AB4q+uFK/OK3L/Xz/9z1c/3xTM8Z7ly7OCwYn/eNAZLVpw85BUwBgP2R
	UZVCeFADxaUUnJhXjw1jSyXIzcyN8eqOwXrYdF+Z9+ppxKAJIoXKAlibYHDVh2VhG1yjH2W29PN
	lM3wH3KWfDmtxjSfstsfr+xjxgy5IUrQ=
X-Received: by 2002:a05:6102:50a7:b0:7d8:ce8f:8973 with SMTP id
 ada2fe7eead31-7dbd259f912mr58459137.7.1797366065476; Tue, 15 Dec 2026
 12:21:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214200839.47372-1-baohua@kernel.org> <sashiko-outbox-271424@kernel.org>
In-Reply-To: <sashiko-outbox-271424@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 04:20:54 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xPZ5Zd-wk6E1SO7xFWS6bZDwa0LaVYCOB+jDwRxoxJKA@mail.gmail.com>
X-Gm-Features: Aa3M54o7LZ1S-EGyAGOl-fbLH5nidM46oB_drVnkCoIvkJw1iB32Q3PCPOXd9vg
Message-ID: <CAGsJ_4xPZ5Zd-wk6E1SO7xFWS6bZDwa0LaVYCOB+jDwRxoxJKA@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in reset_bloom_filter()
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, david@kernel.org, kasong@tencent.com, 
	axelrasmussen@google.com, baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, 
	hannes@cmpxchg.org, kaleshsingh@google.com, linux-mm@kvack.org, 
	mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, weixugc@google.com, yuanchu@google.com, 
	yuzhao@google.com, Kairui Song <ryncsn@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 6tatfaxd5ik55pza6idxqtibkwog6dax
X-Rspam-User:
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EC76B40009
X-Rspamd-Server: rspam01
X-HE-Tag: 1797366066-666861
X-HE-Meta: U2FsdGVkX18vXzXmKpn3grQc4IuynjTHpajNgcX0fyetR8PV+cBFTWmDBERC6Ewb5Kyot/3L9NSZHgbYfYXyRXMry9wIzA2/leW/ihghSulvxK0kfM+DqfB6J7YIWUGI2uqQtklAeTolAvi2B9I0ZMD8u4xAyeSSWGgbKQRpJkDJqCFk/ZqUwl5DZW/6b7jdGmJSXBlIyTIJl+VT34TBACLoTqx39uLfPMS0rAJ2NYJf2RAmDg4k09jvVtgqU77owjZjyIDrDSZvWjViD5LMvJdQxablfyuYWORK8VYg6BPkb+JDBUbnSbNec+0XDeImJubEygYeBAQFkbZ2YRQhnj5Zkq6R3cFiZTuQmTF6c1knfQM+dXILRGTRXedV1ZGRWbn4jBWGmfSPyQd0P+C4mjH9K+Vz1ADgrVMSXSc/+L2eJOzCyZfNaAFaSb3Og/DqSTsGapBukBm9yIwtAJDcqk7QqU94PtORNNpASnc7JoSi4VbQkfgnSQtyKZd5Qfh8t9PVBakxIuY+knh7xcUDjBCW9seFtzmflZVXSQ1ZXHv3hAyYHGvA9E9b3eeegvycea9BNMDW53+n3+pOowmwBlh51Pk7VnI9OeIMK/puBINXWuCaWLND3erZri24Om23F0R6X6m2pSyKnxqsrhwxQm+XVt/+KSqHJMiFZIvkqi+EIX7hdZYjdqe+MKoqV9ZQGFG61LCLIuuWZlHYTBxxTvYO8+f1vy6geZKbyNi/w2UyJ5wwgoU9gpt92AEg4v/dXiml+cOQImIC5lQH4LTi2VG3hN5amSvYkwUzM+ezV5A/VqFUXxAyBmlUrdCEVX+NjiNf4GRatyql6Jwma9m1GpxfpXE6dWeUJ/0G0IuKkGXd/GSOmR1MM66o5obFM8+OilPcKLk4JrcM+nh4Q/v4ht2suLTr8x6FYcGYkLtQ4IO/Fdr8ZoTnDQBsaeBqi5Or1y7ucpgSbTfhpR1t0cG
 MfT2h0XA
 nczAZlUDTxQ6YnIJZRufl8O/sgD9Ia8sRJx1c7ED2Xpd6kyX0XUBAf3+qpwKxyMSKdA8ctm39k4h2dfpEtGRjcQ/y6HUyTzxpytJCVI2ip2tq7sI6vyzsq01ou4xuteXTQB1JPww9kOq0r7VOVBVjeDMoB/eflfpBNPKhM/7Cz7n44QtveM7nYWrCg/EERBQqwAozyeD8RDrvyH3WtI4dnTVNA584Nv6BUwTF+EM7SZvD41TlQG8K/GIQ5vhSgYtUOtMxuuKcXCE3eSsD2699BYqMxQmTjcyXmEStGG7t+BroVNJbu3wWRyEBrbAv5VQNergKe+7iiwN8jylPqQbRRpcDddRU3Mt1JRH8IJeP2i4/BY1oBDBP5UZWzfXcaOVjdO75UCJTjpM32WIF8q1VTpHLjnQ2l7XLlBxpfxFFm0q1nridQ2nHwmD5D2b2eW9hSNJjg9F1zUOr0Leb/Kq7T7DlXGXWV1iKUVAodC9OpNn+CupRzIaqcL4Ues2BMrdV5bj4xbUoKDN4jxShZs44k/0k7EMbte7U/Eyb7GaB1dpG2SQXy6EaNobJdtS/jlMFEDiintzZtMEAtrCmS7UdNv1J1GadHdXqdf/+FCYki9+qkTQ+9Pv/uBeBffF9U584ocNIVQvGfydyijHuv0w20AuM0edbKUYUMi5Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:08=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: reset_bloom_filter() still called under
>   mm_list->lock
[...]
>
> Should eeb21d22a3e1 ("mm/mglru: reset the Bloom filter under
> mm_list->lock to avoid a memory leak") be dropped, or should this patch
> also move reset_bloom_filter() back after spin_unlock(&mm_list->lock)?

OK, you win.

Isn't v2 supposed to replace v1? It seems you're reviewing v2
on top of v1. You're really funny.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214200839.47=
372-1-baohua@kernel.org?part=3D1

