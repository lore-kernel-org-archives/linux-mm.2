Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE352606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOD4zjkv
Received: by kanga.kvack.org (Postfix)
	id 92BEB6B05B6; Mon, 30 Nov 2026 21:12:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 903A46B05B9; Mon, 30 Nov 2026 21:12:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 819C66B05BA; Mon, 30 Nov 2026 21:12:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 66DEF6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:12:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DF75A160BF2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:12:46 +0000 (UTC)
X-FDA: 85493790732.24.2FCBF0D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4E312180004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:12:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gOD4zjkv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796091165;
	b=AqxWrpjGw8bsN/oopSfmMbTf6Mb/S6Rj8cjo9A+QlYj6lw59uEfrewg2+VrCi0WOEN8ZiR
	VYgwBsIUrNy+BgxNo7iPCFAGKlzvU0YGdZb4jZstzwAFQ+TWl8UT22C2v8YVkk074RoahV
	hEKDNMysdq9IGzNuDkbS0JM69WolzZg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796091165;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3zmmiri/wErpcROXVzy6MtNtF4o5AlCjO1Cx4/g65P4=;
	b=P0BXFotI7aSntsgjrnYD/mQeVRdI1YZ34YBDqI2/zjKgKQ+5FZfm6lP/LdPQCAltLZC6x5
	/aYyMjUICxDwng09rRDU0G4SpTxRVlqfnkz1Ak0Nnsk86p+ajZlN6aAEVp+tJcOYMWo68f
	xc07+9WeWDIyKzRXWqi8o5xv9G6abRk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gOD4zjkv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6F52D43A0F;
	Tue,  1 Dec 2026 02:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F581F00898;
	Tue,  1 Dec 2026 02:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091163;
	bh=3zmmiri/wErpcROXVzy6MtNtF4o5AlCjO1Cx4/g65P4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gOD4zjkve65C03V+8PeNdu4M3YUzYAHJhiwxH54ND4jfbYppCgw0KCk0MwmXlRmYf
	 HwJH2E+MpWGFApqmkrwnWtaWuadyUzLs7jPmW2KOUan4otaqolbtAzPjtLHvjzyLKN
	 l+YrcG1EwjpG/VPWbUn+7u+lbaIPsv4GKyJHlabvPSof420EbGX7AtK1yCkptFy9zw
	 BNUS3l+2vhxdMggMZkecI23TAB6ZZsBXOpKZ3dXrhRM2mWSckUTvJYAKWqmkrD5L9l
	 95TjXnD5HLVCN2Gy9byGY1doo1gDsejUiy8g+aoYiPyjgP406C3UbYgzmU2V5rhHfP
	 hMpRHu5jc3fVw==
From: SJ Park <sj@kernel.org>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive reclamation, and solution/workarounds
Date: Mon, 30 Nov 2026 18:12:36 -0800
Message-ID: <20261201021236.121662-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: t4bf8ynr36k4s3y3xpzruern6npz6ac5
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 4E312180004
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796091165-115570
X-HE-Meta: U2FsdGVkX1+6zGKrjQUjy2WwlDy3esZswpOupCzG8rKhode5XgTk+ejfcVBvU1ZqxPcv+6glm2Coq1czRb3QuKdFJoJrWHD7C3k36JLUqtw5j+60dVPRSzKURU12LlPswgMOsM/ruKfwrGS7cukgkqfsawkkNirCw1VVGH+prENRm0z5EesaD9ad07kypljpkmPotjKtWEIvwtjoCBMP1QRhZ+Q99EiPU3YWg4BFovqYhk9nk8tU1FnVI2xOcd0Fq0XMmwZChVcUUNyE6Bdgg2mCma8xfyLeT4O48et9j47HDgBv/UecVFxr9Vn+ASUQsda3nDgXYZuZgpbR/fhHkdTO7eeLaBZTb/xTy+ntX1tSIKCHF5O63hjZeouh3NdfnICJV/lwV6+FX54G9Y79VpEU0okJfVJClPCMY6Q6ADZvQj1ZgTmMEkIkNAkcSmSWuK8Sw/bzc+q/Pr7NJCRAN0UtsdQ9m1d/G0bzZkbab2w0080JhYVYszC6icUDgFHASDaBnEBBa6d+0phbxsSbZOdAQ29jklQwWCaGElj+FNXWeTPokDTHg1BUw1m8Y+iCIiwrUysg7ZJSP+urSycrUlYwWHiqq9DhMdX1+WJ0VNI9ldj/5+5OwQJny7LGNkD3h3XgMUBrUdb9763nic+n7YkoYNlvjgFZHeySIAoguw2Jtpag2bjUnVR1GgA18sUUy2QVFLCDw0VCTcxc2MU0EmRWX3X0UJu9CJDUq3QCDGi76EQ3bI9iWJklMg/yJ9Mk8BeGnrZA/Xv23x6OaknHuHC6aE3fQWaBkBnerM98AAoMlp6a52zFEs73vt7bCfDVY/ikxTqxyhmhQ9UomDDZTrqb+idJ711DJX/pASMvjf0p8XaiAPurvq9k0PypKIbcGzmCOxW0jf6B6mJc8MUAWSnjeMxTYA8WWPoU6mrrizFhhDkr3kaBZYuIekMstHjz54Xf42TSsjqAp/cQFy0
 lS02qNJ+
 pEah7JG62VERIrOoWNUzxjiqFZGlLPTM5jTDamtOnJ1FSP1sNm0ASMYKJCYuqNForRf1ldXdzvikycU8VmI6GfuW5axHV56OcUbgUbsPze9gyAUC/LqKrDwAolwPpvYzPCdt5D9cTv7Hnuen0v6XFx1UcWlO2WP6OP71chv/eBuX8DACZnVz7pV06YYlhrVhIPK6IMVVxvfVBAHrHMNuG1Mv8JW7JuJNgciKFGMm/rNLyNx8EvL2JITKJwq8fQ9SUENTpZ1oFDqjaZ9/f3w0/ATGfPWM9NI+sEjVlY61wEEZJX9lcqIkjaTj7+7FUqqJfZdjON1jQjKMBWHPGHRuilcbB4effI5mK6CLVFn+wICdwyjQ5XocpqwKWRz5qSB69m7Nd1NNxk833JVaP5Q2DO9sByRF83E/dRJHP28Rhve1wTkt9KgTGyfd96DtTqJMMV6czhsAXdkOjd/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arijit,

On Mon, 30 Nov 2026 14:01:17 -0800 Arijit Desai <arijit.desai@crusoe.ai> wrote:

> Hi SJ,
> 
> (Replying to https://lore.kernel.org/damon/20261122202258.161562-1-sj@kernel.org/
> ,
> as the original mail did not reach my inbox.)
> 
> On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:
[...]
> I tested both the age_ms filter and a small coldness threshold on a
> vLLM CPU inference workload.  Both work as expected.

Thank you for sharing the great test results!

[...]
> I'm also sending a patch that makes DAMON_RECLAIM apply its min_age
> via an age_ms filter, as you suggested.

Also appreciate the patch [1]!

[1] https://lore.kernel.org/20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai


Thanks,
SJ

[...]

