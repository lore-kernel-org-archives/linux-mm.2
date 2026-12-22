Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF6E4606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cggj4/4a
Received: by kanga.kvack.org (Postfix)
	id 0B4336B05B4; Tue, 22 Dec 2026 03:58:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 065366B05B6; Tue, 22 Dec 2026 03:58:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E96DE6B05B7; Tue, 22 Dec 2026 03:58:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B2B1B6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:58:01 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F39F8A964F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:58:00 +0000 (UTC)
X-FDA: 85571016720.07.761E11F
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id 17C90A0004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:57:58 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Cggj4/4a";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of glider@google.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797929879;
	b=ljCQmoF3RiKT6u/FR6VX/Ol9o9bm2xqHnoJG/bzUNTQ9tQZYMRgdQb5ZFd+BEms1L5iqUW
	JkU0C5Gul2SPrUjZQT0X3gkZzGZgLqNSKOu7h0m27psISQdA0iSK8IjRMXxkoLdrCQUveo
	QmKC7xpEcPl9OlMJlweQ14noDx9fw44=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797929879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
	b=8H+s467QpLkZhCdp7eZe9TDbWuIxWoMaHCOXYWTSNThpPwUGDxYU/qTTkQSDkyaohLmegE
	hWBcVqdKvVWHJ8ZLmyobSOCxjJmIaTv/HpaPjG3wwJoA42LlIdMqKhmBrGC5UU1vlyVTXZ
	CfTcKjaopTsTdW36OQFp7tNOrQR2OsU=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Cggj4/4a";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of glider@google.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so659007c88.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797929878; cv=none;
        d=google.com; s=arc-20260327;
        b=s20W0vnrYAq6t+ZAsP6+rCgX9pzCBgamr6at5BGUe2W6tnMky0T9J12b7r7+X26Ivb
         5S9QyKxOa8U971DhIpb7+PVs1QK4LPcGgM15NhCQ8AF8kCo+7DwPIuseIKjIeZxY6xv4
         peKicgBKQwgg4PgEbUm+BHPcopzk4Boop+nCO4gSoMKf6kMUaxRO/4gWfBIyDAHzhnA3
         MGDfmDRnH5lkHLhheAKpUla/6vVvQxwqSUVqgQmiU+Yd1Pi8rnpERuErdhDgzHv4RJa0
         ukO2OZoUg+nNk4OCmdXyr4i4Ys/Pqgiqrl2RqBLbQwsIHseacLBbMfO/PI9Uf9DE6O3e
         fUWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        fh=ou1z+kQwuI2Ws/H9t8yRgcQZh6BHOgBPpx4l80qGANw=;
        b=Do6t1+wq5VYn1IwpWrgIGYq7Ob5FnV7VsihXl71YpAM7v0+R7Qyz97P1KM0X5f+nZE
         ms7kZ842oCyM6kccwecR1y9H/PKyVcC0z7z23MOUtyMJbn1u3OWDqbCD4UoS5/zhx6bZ
         xdWvrPS2y52NdmQVsNJRjVv6HtgxlB/gDtgLn7BRzFP9PzJGKqoRZPtYVSMT/fezkx/U
         eg/bq+vqKfk8ixqSkAdV80xyg97gj4wJzdchod7am1p2xMaelYSv9hzThpLYxftJBPmH
         dI1JhhH6IckDMCt9tudu/jX5p0wc30QljA+3RUF+RaXUCJ+ASXKQ8kQf85OElYpW8+EQ
         HVdw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797929878; x=1798534678; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        b=Cggj4/4aDpnM09IU+1TEqJvmTe8+SpxffIPlb0/hydQ7qtq1LzV1dKospRoaRw4uKx
         XuToCE6d1OARuwEA04uxpwKFL6y92Z6/hDxuGba+L4Xx5oTL0mltNmdLpQXf18BUDv63
         C9IB2xOdc+lVzCkATT9Q3R8IusP4wvRbK5zsgJCT02+FArjLkFzNw0B32PUKYYWlX9eI
         K+F9JSuFs+p60MnV5IX7gwvtadtTDeAu4EvfWlY0Li4enU8U/lB5Jl5pmstVCUE8bVF0
         B6ZXqewvc07jZr19aXVkBwCu25VbZnFNKfLlohQfL44hYH6XXpBLO/JsJZZBlQFVm1aQ
         +1Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929878; x=1798534678;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        b=O7h4m7uPb/iCtRDImPJeJdqhQrjfVrRfeGFjrTVD5KUv8M5fduBq2An1w3BFf8oaR5
         ZgjshjYP9zrl3PYzi+80ZlZb8O/NZ0oZxFyXL8N1RXdw2+imJWFyCA0xBUQRFCbkj60x
         r5rPlR5qeuQDdpipGPkwxzGYG3pRhBHwxSeFWyXksve4+0DUTUnNB+omRvbSRGfssPPJ
         2NEvJN9hF2Ur8dqAh3gAHICga+99iBXuQeAoXLQqcylC6XAahfxjedi8rLCZL0wx7w5w
         zZCbPWxI8zjDhD25OcbeDkADMun/LgzNHeUxUIYfNLCsAxDaCW5o5+Kf7wPIoiHkNfKC
         AD5A==
X-Forwarded-Encrypted: i=1; AL+hErG7riyLU04xu56VUnb5bUp/tn63XloYlM1rHXq7RgUi3y3Y0DbBZsMKMj9Lqctj85JvnF+hPz0apA==@kvack.org
X-Gm-Message-State: AB4q+uEGHiHikJKsm4+QSx6hGamsmFcYRZn1PBooSBcLei3wkq7MnXyW
	K4GXOW3QrW4Ez97S385mn63B8JLz3DPv+5yEsb0pn5gbpInEF6SVzk/5oYlkKp3x6G3YIo/jxq3
	a4UrMgVKcLtUxaYyMJl86+SZgOs0l4F+zo3KA2MiM
X-Gm-Gg: AZFdTZf7Yyjnj8ONjms2ZIdFcrqRb/039Ioss/8BRu5UvSMaegotgX02qyi2UFs3peJ
	W+QKt2B9GF63GEgucGDBHZoBiIPoPgp9tQjKzaHRxWGqLIMBxnF5XUmJWVjevv+4gxwujD5xkXq
	yAwKMQatslnk5peazTha/aTzvgnRbSryw2glxFxcGLPf0jq+fn/qxj/yM9KW1e62vhmyCKNF/rL
	XeQ1KpD+uPZPDYiFLwSujP34s4ELPRj07Ses2lHL3/q7UqxVCBVktkwNNrWxdfoAddVhrZi/9tt
	q9qXe0m0QX8T2kAkVD/NVibzOLZIOcl3zyKvnxYg3gizy1iTvbCaFD/JrVpOg01CAZ9ejjlNW78
	A3GzhKI7jawkQtCmRzAHs54ixUmO2I8x2J+VzzN8wTF9Zqpk/ureJ+8/eIzCix+40m7MJDVQFFU
	9ZzFOo32p+I6/F
X-Received: by 2002:a05:701b:418a:20b0:151:2e62:fe6d with SMTP id
 a92af1059eb24-1c9b731b855mr1320806c88.22.1797929877085; Tue, 22 Dec 2026
 00:57:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220134402.1021531-1-glider@google.com> <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
In-Reply-To: <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 22 Dec 2026 09:57:19 +0100
X-Gm-Features: Aa3M54oPMaSgJj7O8YljHRdSSqMs6WcgBFp-xNY95SaKcFSzrW79cCepye7qVGU
Message-ID: <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
To: "Liam R . Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, maple-tree@lists.infradead.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 17C90A0004
X-Stat-Signature: jx5rg1pwhcmgdbpondqikx8hm38sohuz
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797929878-436441
X-HE-Meta: U2FsdGVkX19lcR2k0A5yJqy3mZsuQW5lni8eYcJAxeI7XdQTWCkaxPVzfi4DE5XhwkgtA1NHGACWkwPyw2uGsEvHQHxvrbWZmRtUB0Cwx0Ex6QvpLrKWaV+kyMv0/NKClyzBid4Atfy79ChxkLyDr2+hs5nhdRun2CndxAJpVxe2Ury9oaFmCpFcqcOw3iOUslV7u+HmNqDoMuU/pvlaht18ck3fOqu8H9BHVy9P0X9BCh8vVsfHP6WAMsLA6NuxcSJPJjUOFzAe7PjTbThDQ+5oCJZDhM7BA55wD30P/mJWiwaQYIeFEzGhub6nFA+5NIodET5LspaGjHiP9SqHVioa6lrNgnvl7T40T8QLpqb3iOEVgA+zt6W1x/BoZd/GkMYyeD3zXcHK3bmPiq40ru0ibyD1Ib+4nqIKOjEVeQgf1CShwUlFoe4sMXbIpEUVF4afiMPEHbjFr9DnL1zHIaUv8B0NIT4/RW6EPUniOxbxTjU7n9jb6V8iFiiLSJLz+XerNvRSULXhshXXhzplTsAB1PnWxx9NYJ3UrOL9mImk9xDMDWQq3u5WeOB3Ddp0u2pATVbxK0jjpJWhmi3BahYV2zvThOYl223XWekBcsSDRdWM+PX3xj/1lFIVgFOZdE35Yf/7GoK/JvVQN20HaFKFbNRXhhi73s9KLl9ut4BY0oN6pmqMOKF2oJ3TvNDWtXCI/omuLowv0fcJMbHxKhTOvtv+o+hPpqxkPFXpT17+XFASNeEROZuVotjrNoPLPCfgxooybrjH95tmJPf5wIVFU+naT7QzIxH4G3Ey7GSpQocbrFh+HgALmzmogqDgg7CVe6OF9oJrjaHtYxVcjFRJJWq+XWkMOqnvvWvQC/anXnsR19j3Nh9q9TIszPWlH8FgQ/8p6JpdYQNp1M/z+BS1FkZm7FpSkau8UITkoeV41OcYiYeJfF0UrnUbPiCJ6AK/yZb24qfnn9Acuy2
 vob7A6lk
 fFK3br1IWNsuYXyChXabOtXU8o9sI0YAhkMb9Q4QWVUwKOVQL3X71ykhaNEmOPUEiU/763C/CThJ0m/JVRgP/EV7TwZgNrWBgPWTsa0scRZrWA6vcibiWVkDEeZ+p7jkbD7xJNiQV4g0x0lKf5vf2mekNGbHNdZFgLLQeQ5MgFSxYOT8n5J6yFnwIe98Y9ZszWE3Zqk2K6+dOtalxE2lCQrTx2KwruTZxpzX/QOCc66hnLToSDjF6KAquyq60gIRFKFvh/bhSGBgCMyUsCvRQVboE8cOmS2ewAD1CPHg8+fca2O2CsY6rcOUd8CLw6OVSoNquDktfQ1NCfbSTdT5Blm9TrxfXc7WIOZQ+1IaEVhuYcDoZOQqb0Fl3q9Mnbqnwcxn4RPNmlJkyMa3Y/fCFcTDmVpygWqXlzXD8QnMCgW+Fz4+TfCv1FdACWG+mrxa1lHiDfb+lZTi4PwlFdlz5ioF2bPIz/+HnXgQ+olj6S/mIhxSIqkaWFC32gRxPxgCKLSgs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I have the same fix in my branch.
>
> This does not affect any user - it is benign, as you stated in your
> description.  So we shouldn't be sending it to stable.
>
> My patch also changes the kernel doc to make it clean what end
> represents.
>
> I've been holding off sending out unnecessary fixes until after the
> holidays but this is the second one of my fixes that has been sent out
> recently.

Cool, thanks for taking care of it!

