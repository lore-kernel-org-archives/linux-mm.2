Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B3B9606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 21:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvyVuM9H
Received: by kanga.kvack.org (Postfix)
	id 60C926B05B0; Wed, 30 Dec 2026 16:20:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BF5E6B05B1; Wed, 30 Dec 2026 16:20:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AC836B05B2; Wed, 30 Dec 2026 16:20:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A9136B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:20:50 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3306814014C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:20:49 +0000 (UTC)
X-FDA: 85601919018.14.B3989B2
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5B8111C0005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:20:47 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tvyVuM9H;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798665647;
	b=UU5WQseASt9xoPlLmAfyvpuPPoy95RiaXeIJawd3sVEV+zfmyl1NjduplZzPVk4sY4f252
	jYeB5ifbc17wHbDCX4CuzPayyiRjZbekGXEgKw1rNYEYQg7EpgmzcfrcIqYxDrcCFnnIOf
	PzA0Zv9XfQPwhtuJIfJVPgvpSVzuN3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798665647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
	b=4WyLSOifQbBZLXJUsw29X2vmJTVeZLF85kNQubtfKkAjvMdP4SevNq3AgBy0BtIM40SIad
	8VY6FrVxYziNFA9bc2Ze/0VmE8LKm6hLv6MG/v/82t0a2s4iMz9M3S98hQubKGerKwrVY0
	3pIe/z5d3tiAHzL/FV7W+euIzL06UMs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tvyVuM9H;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so238765e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665646; x=1799270446; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=tvyVuM9H1H0vQ63GUC/nWX1aL50HmjCHFFm2QAOPZuVg7Eyl5kMpD7waTGIiVQ2Yq6
         yZGenVP2HSBXCqihpJKL/CDgNtyDa/hIPFoMw84rSmpJ59TyKXj0UAv82Ns7ZcfHNfUW
         K9Ht86S4PcaXK9gQv/+12G/6iULbmiZ62hC3s1iK+hgqE93Vj4yF8nExy0vRHbU5ylaO
         ajlnQYoRgT9SDfeq2mctcYl45VCezG/rJqlcWurTgiNNZTzQNPeztV0jvDbgD4OKcXgI
         XvFR6nh9Uhk8EUxHku2Dd0cVqDJMPNZx8jKbMKpEGwlhh+NopEe2Q1maLB0vsnxfA1+o
         ZhyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665646; x=1799270446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=Xx6Wv0bbtELM8SDHvOycb4xruzfy+2lgqEYNdox4Ag28zX4CTKRXh1NfWmUN8qfPnN
         Yz6BxTpNTw6Ci2Jj+VT5Ae4CVtybGPk7X8hRQ/Jm8WAF6s+x0V/x0u/RtBt4R0MQPTZ6
         wvNXCNCBuxCP8/FOJc2XEvF2Z2JMepKwmcHFOMswCEU56BGUjAyTKUctCgtPMmc0125x
         X9tNWD04GWxuPMb9eIUbiAq4mMOkn6ikitT+S2LATDJaYShMG50twp/5Yh6qCdub9WBU
         IvwQ22VwyScSkY1TEaZK/UzkVJW9Hlkuw99IuXwGHWu7OxgGVkZy2yXJgYIda6IUAxGD
         8Q5A==
X-Forwarded-Encrypted: i=1; AL+hErF/XDbPHQxxd7HKqUoi9EmuRVw+pXn7BuxCMSvBwzTqz+6t9JrH8DX1oXPQaObqZTHZXTxIQuW47w==@kvack.org
X-Gm-Message-State: AB4q+uGfSBciBWbV0jdV5ISHUMSs/7CkKLRIogugzH//2iTXpcv8YHyb
	vpCIdcbgrqWjlPwAsh/Wct349mWf0MKXqZclobAr1x4stC4pzQfQFl3S
X-Gm-Gg: AZFdTZdQHegD60ev8hX+ZoIFCnylwt+pbWB3ZZVBwCd/nf1ZewvJBrdYgdmeXSyBL97
	GqVZEogXs8YrY17ZLR3/oXmEjQcweIiCc0+2FzKMQTChPHpTwV3kYfKs3uFTb12GT02D+G6Qdy6
	qv3YkzKhXsYf6+UkTvjH7LP//+p8OGsvLfx7P2TdcJpzBUiHGUobUkPaFzyvVgZk+VdRXZFWl6J
	+WyrKKWrIJODoCbT3alRh3WJBx7gr0tkww64JO5d9hA1Thdu3sCEkK0MT8qYtoSym2hkrAEF61r
	RsKJcYSkGMTnxtIRwx3xKYldeaS7hjtvSHl/rIb38yRLMxLbblkKBJkINP6lPKa5JwDi+yJu+kH
	AtO16rS2yeW9uruhJGxU5H+/o5OFPnNhgSRdUeZPkM9CZf83cyagjAxjXmBnM0uYIG7sGCB9vZW
	lGVNGaxV8PxyiUyn6mPRtu9Y+TZVcbNL840644ekeB2Em+LRJaQR2aknwbtngUpvKDNPZWhIg5K
	j0rLQFA2ZMCtTmo4uLXFZ3BnuHpEqKoEegQzYqg6HgHTwBEUJmDuxEPtmVu0qmC3f1vM0E7rwew
	ouBevAITyTihr7KSRElrwECXF3MKwZ1XLZLcK5VEWRdle7o7Ebe2w2nF5Ga5sX2dY0mutdmy63q
	4wKizYyu2gOhhiDt2Ruv6Hx0xXt5JQrGQKbygeBU4PfTdKY3ZlG9GN/Bhq+FNB7UunbNSsqt8x9
	Bv27YbPViKQEVfpzDIJg1r
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr400945485e9.18.1798665645684;
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm908364795e9.6.2026.12.30.13.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	Chen Pei <cp0613@linux.alibaba.com>,
	conor+dt@kernel.org
Subject: Re: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Wed, 30 Dec 2026 23:20:37 +0200
Message-ID: <20261230212037.51135-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <sashiko-outbox-292966@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com> <20261229150506.1644-2-kazuruuni@gmail.com> <sashiko-outbox-292966@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jaddr3o9p75hsc85qu7zid69jq5s3tsj
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5B8111C0005
X-HE-Tag: 1798665647-185214
X-HE-Meta: U2FsdGVkX1/V4EMdLpIeWTOMJLFnEqjN0t4cVs3zxOOOr6whH1uhFrwAQxiVryqdeIyh+fwuvBxDCDAMeuvpOhQ7Rtj0WxFVbqBw0hdhnE1G+kEVVePCD4q8iMi1Mji+2OetIA82/DC88db15TmEWCe4j9iHlG7sbRuNoipPxOj2zvY8sFrFchenECUuDlggWWmdDMCU3XegQGrIZjommz9AHJLuT1axR5kV/UD1GWsiyxccYivNZHATLjHDebGXI0aKanZgdO155GCLw7zLwpt9/+jnrEflsR9qWMyuXbfaY1zXBrCqjzVEyChJpU1pJkMCjvk+llSlbZNmDh2EcZ5GA2qaehTQrGTjXkdiGs1UOcg6LMarOU3yCf6mGg2K7DsRcK8HknPBAV0z0qwjHhVuqqKf1AtR1BE1zXnSkddb/TJoKTZ3Ri94tn3eZ3YFAO2vGvgHHChVyMh1sSBuqvNRoTyRA2Jv+bAA+FqQXZ8AhBu5VcWEQutJ36YYRNHsWWRgGB/oji4QCpHk08cBAtuZB5rGF+3IfcXS9ly0rDPpQNxZ1HOPH0I5I0TCSZenh3CwzSW75U7oPplVTeEJll3u5z6hQka2J0fr5KQTe95jhGZJ1XSfpYujDtGG+yQUGPliqOTjR/UdMfFjntLyh0i9EuFnixWyw4i7v6R4ub0tQQOXDsf4U0glQYdWyFB/HfDoY5MadhuNhxU1sX62gUuBXFWKxKimN27eY2TJppnbirQmPd+sBv70yeB+MOkSy2DNEskovaYGlM7zNt5FQfPb/yTTPosv9xIy1EGoRVoSs9DQNdilZIuECLgfhHyPksuu7MQAGLkyfuLU6M/agajaeOpWXUTAke8ZB7VSFP/rpF7rcrv1LThYIdYM9H+hEdaoWq6f4ZSRLOZN1KaotPxTbZ7NFLJnZM9jD7VdwDta9+SDrDTdjdb+KVVCZleShy/R1ZBbG9JttQyqEpe
 icyKF2oT
 se38Gpem9iQWU3ojBlOgMdF109fGwnD/8gSBcbP2WBY89wF2xIoa46rXi8G/jn9qsEKdDIFFUw5Nm0lSRO/+ZA0YGPZb6n9ThrQTvqTYtu38y7mGdqqe3ld2IwrdTMmTg23q9cSID0lhdKIpfjiQ+I1PFwUy3GJptxf/jKJEG2heD2esfb8Bgvimi+vt27KaTF+9H17Tl4RrDMYvGcW8e2w2RRoILZ7xOGkdzoCsYx/3JtGGgthxq1bNWiFHD/31Fq4EJVT6+Myy0S1vhvO0iUXdbaXsh2bmOinje7Ktl+/8kldb5QRe6ckZSWOV7NEh5pzi1U4HXGnri8CPlA+bCrsEAahMr0bhx3/MnzyZenUWZOXcqaDJfRHFcSFyWxYKFPPCqErg+pP81nAc2HcfnEUfDl3VTdsI+a6TM0kjvqM+QdJuokj60u/WeRy2zqmhI2EsK+/Q2fjO0u3uWgpL7T0GiJeHtmAyLqapZLCQS+952w1t90jZyRfvY6FpRvbbRh7sWM4BXwyCZDuNSyWbwrKXs3vZkgy4nY8hk1nFXzngQdjCvLKLvvoJtY4ofTZReDo03RQGCqJ/Rm/vDQ2/49kB3pVplOVdoCZxd06XZO4A4RLKKdm/hXsQgrgDE+1M2oYRPvi6PBl4WhZPIYVwdLioREFaG+BOSDgPpDeVSJGzLLIfNKhVH3uJT7YzfnqXeID6knFsI9LxGoMjAvqMOcleXRN3LuQoHFZQ5Ue9GnhCIAnM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 03:05:33PM +0000, sashiko-bot@kernel.org wrote:
> Does bumping KHO_FDT_COMPATIBLE to "kho-v5" break kexec handovers between
> v7.4 and v7.5 on all architectures, as well as v7.3 and v7.5 on x86_64?

Yes. The cover letter lists these cases with test results. Mike said in
the v1 thread that the rename should have changed the string [1].

> Backporting this via the Fixes tag would similarly break v7.4.0 <-> v7.4.y.

Also true, and the cover letter does not say it. Mike, Pratyush, should
this go to v7.4.y, or to mainline only? I can drop the Fixes tag if you
prefer.

[1] https://lore.kernel.org/all/ayesLWYsZz_OB3H1@kernel.org/

Thanks,
Seke

