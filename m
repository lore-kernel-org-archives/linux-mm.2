Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D0E5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 04:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG0SUge5
Received: by kanga.kvack.org (Postfix)
	id 6E2C56B00EF; Mon, 14 Dec 2026 23:07:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6926C6B05B1; Mon, 14 Dec 2026 23:07:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55C106B05B2; Mon, 14 Dec 2026 23:07:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C875C6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:07:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AFDAAA81CB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:07:26 +0000 (UTC)
X-FDA: 85544882892.20.F76EA80
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id B38AD40010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:07:24 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iG0SUge5;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797307644;
	b=BTgVKhAdWYovXu06DA1zvb/dsS9e29BxIittVLD5AsKmVPpxYgPzpJsPw6W/muijj6jE5V
	7rFxRMZUFT4G3TH4Iftgv56MJqZ1IBnPPa/JbNwd648wjrc/TyjZuHDP7qD/1T+rtgJ4vS
	50z7vp1l2A26om4v85e8nrVRs+/pyew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797307644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iY8OYOtHI98y0hJ2XOXo8xqVO+wSY5iklpehp0gH2r4=;
	b=jmdIowfzyR8Bzm+CtZzO/FkPgNIoTKIq4UaAZ1QZn+tcHGQeVRQPZadC5siNyd/zedGxkr
	97WHyMDVwRFScCSaEOZov3TVahf8RX2asgoT93z9M40YL8F+JiPX0wKtPMA7Z5hYVkB7UG
	3amfg2cid+kTgAo1yN9PzBX4zupdSQY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iG0SUge5;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E56BE452DF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF92D1F0156C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307643;
	bh=iY8OYOtHI98y0hJ2XOXo8xqVO+wSY5iklpehp0gH2r4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iG0SUge57fkJQpPxklbDWGaKmuWAyrP4fTFXbPSiK4YO6XU+uJTeaNjgzqJjpTLhV
	 pRPQZLN3OvgMT/n+ciDyAVgA091Tkfy6eDKfneeVHrzmhtssb60/Lw2O6lmuie+Slh
	 tUaG4uEpuRPRiWm7G6d+pEjNaGP64KqydcaMzYwqVp8RtmmRQ57coScnqt8kE4OVbD
	 Kbo1jzz9WNLlekN8GSu01fLHLVeFqod8sS6GmjmuS0Hm4xCV35IKKnef+DELZ2poYR
	 yaBii9ObGby6yykvOaon9MGauOfEfyUSwF4StS0o9x9pedcGhaM1EnLGeP/Xwl/fND
	 DU5omZW2062yQ==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94caa6bc4d1so49225685a.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:07:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMoY1rJFrqK100enxs3iU6atu4uyNSOFI9/1RJCpHZ2fcDgAS6GG308O8XWlyOjBY1SmZh20DrFg==@kvack.org
X-Gm-Message-State: APuU4Z/bEGpIORkzpZ13RQendSXv7NEEWKecZUT3WQogjlHNLh6Z9eYW
	oc+9ZR6dRrbYJVKFWcfBrj75LyShvs3dpqBeQT1hR6IMk2f80T5Xt9CWBeIfOCNaMOrXgcDMMqo
	2BPmT1Cjoaav1UBlIGvFrUll6GEzaQZ8=
X-Received: by 2002:a05:620a:3911:b0:944:14f9:8ef5 with SMTP id
 af79cd13be357-94b0038e00amr1862551585a.59.1797307643174; Mon, 14 Dec 2026
 20:07:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797230276.git.zhuhui@kylinos.cn> <8529630fddf962544d9ad857739c293cc91cc85c.1797230276.git.zhuhui@kylinos.cn>
In-Reply-To: <8529630fddf962544d9ad857739c293cc91cc85c.1797230276.git.zhuhui@kylinos.cn>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 12:07:11 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zH_yjE18Syb9t6M3fzqQWDXb6KLvn8g6nZSrWJ+kWMXg@mail.gmail.com>
X-Gm-Features: Aa3M54pZon1KZTn23IEjatMD5l9apwvR6XCIk9JO8Iy_j2v7QSQjCcqCMuhwnKc
Message-ID: <CAGsJ_4zH_yjE18Syb9t6M3fzqQWDXb6KLvn8g6nZSrWJ+kWMXg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: vmscan: fix overflow in proportional reclaim protection
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Down <chris@chrisdown.name>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Steven Barrett <steven@liquorix.net>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: B38AD40010
X-Rspamd-Server: rspam03
X-Stat-Signature: hry1azt1xq19psihqxemh5ooy5yz196e
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797307644-905621
X-HE-Meta: U2FsdGVkX19vANKXxu/fhd8GDb0fT/nUbIgxTltnA3uwkO8pn7I30b83W5Ag+jUZURtpiUGNYmOYDTL6Xbf+aaH3rE2nH5YKWhT1inCWoH6FZCKuHk8LYe2EM7IO4W5SkJ4SN2HroDa0rtk5mnW7Vm9kWVPOs31gorrfwKYSxDS24CCwnlhuoon95xiK1MuTI6KCtC50sM0XLWivohiD+VEM6E+gzdmPWMOrMebqPwfuEWx6Tl2EDs2YrsrrVjQTvBbzW9sFSf7iq3UjNIy8uANaqdxFYPikviC3aX1W5AtiWibRMLRl1adDJ/0sSVYeUIbc11FLD4E325K7uRngbQkWs4fs5ueBYGeJ7njYcKt/CIHqOqiRx29Xpx7+Y87qOqZn+z0wqemEsLTd11IQPw4SOYpncNY+2ZMVPFcKpwJ1R+3JE9xjLj0GW4FVmehQAduYTYdSs8fd/VbE9qC7d6/oQSFTIuLqJpNx9NpVxriaEbsqfA/1GVXU+jlvr54/lMFYGoeIzg2vGcls1mhGCLuB70/uV0JhsK0fhtjrXCR+zO3K3Oyaw6niDZ4+9ycsXKnM+7FT8tp5xABh3O/RKKQpMAoQI8nw1bvNytd7IswrMeL9wxG/EkmzsqkGnRHPngt7sYMa+p21/Dw2FA2i44HU3sGA3VjVp8HswQ7gIgp+I4cGTCYynuk+HY3mxH8JTARo2QIDWb+7AjETURYSeOd/LmHyvPR2iItHdLjI9eJ8122KZWhN8nd6Gw0YgxzF1baOT7F0st/g66y+MRZLdUpA+9gKj0Xma0Tzh5Zzb36Y0L4IvPmxLS66QYUZzjCNyB7TOXfE0aPmkJr+zAfZxC99ml1K9CtZo/CFkgCni1tGnUbcT5HH5MpO4YLP/o5AXFc4Hvqy8aqtLSqKjt1PRKdf86YjawqwCVfk66t7Vqm9AS2tmCaFeikeN6KTJvY2rmhSeMGuZQ6s/3amnHM
 RpIOMpNh
 9efgyxri+Sds4JwzxJWzCQ7YbYeds2QDXOv5GjjgjQU8JkKqUjPrQuabKszuZyvdozI8FqlnwRm8Z3NOLrobm1gS+PK6LF5IVw29EDfaYbGmrU0Q5wS143JUIHpD1IQlbCs5vbxQgsoTWzyFSp1P2z5yCKGoJQtPFPtGo3owVFGGIXdOZqH/LJgtQOVAXkBzKz0FG+fkVl3fNNRP+Q3FLj0loaOoGThlG/XTf0DEb4fDI0y9ECtwBkTVRUTF/S26w8uth6cGr8s1JjGEufc2NVtP4WL7y/8y5lZS1kvsvR+SCwf0+AiJvpzG00yOM7rg9ECqjErjVoTQqiXXJ+zuzv6ZEIYOpYtfs86RGlDPbBgl2KlXmNcdQgs+p8OLXXoci6HJPxXomzeny8JGjixiIxIxfMDHKYEea3shh2VC1WOv1tkiH+pC8X0/fM5q44clBTGjY12uygdZu4pvqoYbpfylqhPadSZRXLC9jopj1roVLo1MU46/ooHCIcagdM/DpNkH7Z4E9KSzwq1wHhjWEZ/f+syhbNVGzgpbza1OkpD3aDx60L+DFZRc01Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Hui Zhu <hui.zhu@linux.dev> wrote:
>
> From: Hui Zhu <zhuhui@kylinos.cn>
>
> apply_proportional_protection() computes the scan deduction as
> scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> product wraps once it reaches 2^32, so raising protection can increase
> the scan budget instead of lowering it: with scan and usage both 131072
> pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> budget from 98306 to 131072, while the correct value is 98305.
>
> Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
=3D
> usage, the deduction never exceeds scan and the result still fits in
> unsigned long.
>
> Fixes: 9783aa9917f8 ("mm, memcg: proportional memory.{low,min} reclaim")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Barry Song <baohua@kernel.org>

Can we take this patch out of the series? As I mentioned in my
reply to patch 2/2[1][2], I don't think we need that patch.

If there is a real use case for proactive reclaim through the
lru_gen debugfs interface (which I doubt), we can revisit the
issue and address it differently, but definitely not in
scan_folios().

[1] https://lore.kernel.org/all/CAGsJ_4wn-d_ZTcF6PMarz=3DpHypVdp9jMJO2X7TT_=
tGi4Mw_e2g@mail.gmail.com/
[2] https://lore.kernel.org/all/CAGsJ_4xxWa0WHZ9H8EVo69hxb+6S4TSs6tf863yK_0=
1vXZi2bw@mail.gmail.com/

Thanks,
Barry

