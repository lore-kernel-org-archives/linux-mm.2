Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C49A9606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc4yy7o1
Received: by kanga.kvack.org (Postfix)
	id D0BEA6B00EF; Thu,  3 Dec 2026 06:31:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE3576B05B1; Thu,  3 Dec 2026 06:31:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF94B6B05B2; Thu,  3 Dec 2026 06:31:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 58DBE6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:31:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D4EFEC0689
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:31:08 +0000 (UTC)
X-FDA: 85502455416.15.41CE735
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	by imf02.hostedemail.com (Postfix) with ESMTP id E840E80010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:31:06 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hc4yy7o1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796297467;
	b=SIHnj5AudxkdyKK6J3aucz/04CSREaGipWTORI0vIIR1LeOvw+J996tq6dSEz6whaxqm7k
	5MV21pC2ga08fB4M3P6kGw8n/DNP67YyOj4XFdLwSNl9L8jfw4iTS1C5frAwtxfrKnMIDC
	sEEUa1QXwaorqhWJ0X9A8uCofIwlhD8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
	b=ZElRLNa/RmV/FD95VgS0WXFma9Np4ayhKllBkO63zL51cpvEyAdoox9IjP7rhXmjcVJune
	tX0ruzr1pMcmt+Phe+K1keeQtSt+3twd2plEFlWnPDdhKr4ervXAzH2zxEqlC8qZKclkrZ
	WA3t6UDz8i2t3OI3VV8avyM7ZktyKOE=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hc4yy7o1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso6050908a34.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 03:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297466; cv=none;
        d=google.com; s=arc-20260327;
        b=N3oXq3Cw5iYzuQ1lDGCNt3TUDfF50g6TSTBa0MCD0IcZ0KBQaxJpk3e794pLAhQCS5
         xDYRl/hYvks3iM6aUbkV7FLdveX5DqnOVgvlHAt1hHp9+RgS2OP7IcMpdSZGHR06CjOl
         Jl1oLPYL7//hVFzjJ8+B2TwZp69JMuMFGin3t3dlUzzAIfoYpgrDlka6M9/WU9CM6A2n
         HqCDDhTIu5GjP9cRF3Gsbo/O5czUdjLqCrKzNXDDExy6/5KBja+bgnfXXBz1par9zFDC
         XwxF4NX0aKXp2HJfr7PlR4E3y0LaB24RUWN2Z2LJSwMzZflCzA1Iy19t0omsPzo/kiIN
         u4Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        fh=UvYs+rSniVwZfPnT/K0nz9N2BWqe8bcJhR4mKIKeRx4=;
        b=P3x0jRf803KGPvNISCqCroZXIL+UUU9Y8YOtFYOgw0rC73VuIudmcu4myHbDoHflio
         hSMVo7riMx6RXeOq5LmFviyZrAKEtXA74TDXutcLKhyvkl3W5EgP6/UTCLnBvKK+19GD
         NwIsPJw30hddxbNgbQg05IREs+4IchRI1DDr1r8DHSOZNCm63UXGsHzepPGrLahwE6e3
         BWpObVhoXuL2ESrSlKAU7/jqZj/q+zlJ4gU4TwJSLn3FudJk2f8/vPx2udWcWmUXxHL1
         kZS8Ot1PyoFr3q+42IjSuAs6ptopZCMmU6Cb4mZwAoqh1Z2TUKVFwdlG0fAYkG7tL7C7
         1yaA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297466; x=1796902266; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=hc4yy7o1UBzZp8lAyMy7WHLX5ipe2LEdWxmQtMjXZ0kzInS/uHiZNKEqGmV2f+jTfi
         vHcAOSkOrnYk8Ea2KyZ2HLuE+hYlwH2v2/OMi6dfl5F+7s0oVJDPhM2kt0iOrYoZajUm
         yifNwcTGQ8WzMH4hP8N2xgrLxqG9eNE4IXBmcEaOihyRUcJUJRpJkjB2IkJNBLxVWt18
         gXVOifS+NMoPumkAHGgEnGmpyng3YoZT2ThUHcYTcem6XJWS2vomP7ISItC/FyVwNAon
         ljMdSkqWoCKtp81JnX08q81jVUwOtbDZDIxb7LNyFsbKjFmfig53I+5b4d7XyopymVMt
         4fFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297466; x=1796902266;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=jxZ3YRC/ygFrNOzs/oP3deCt3wrogs2pCNjx8upE7Iz2TzNnWOMBZyjmWWi+pyVxXj
         PLFuIv422YckLRXZDn38ow70ZUCsoUUue9R+J7CmO6WVC4MCrqeQ6PYOdujrIIGyn4AV
         EDLTg8fzUS7qwRC5CWYE7plxIYdQDWek0DJ/zaOWZOB7LcjWErtEEPcJzo1OVCglPkRd
         jZyjwM/r97OMZz/DycSYgvZ2uP969iGruV47C21iNn1nmxNOcq7yL2xUD8Di7yVZxcHO
         ansz24nvjMRMfTi5+a9mMsV3ikOW9M2vBKitVbdmIIpvEPLvyWnoEb4CPYQrjQHjBbJu
         O+rw==
X-Gm-Message-State: APuU4Z98g1YdnpCUXqfsKCMYD7nrbaVweSQOE2aDHNnH7fVeLl05BeTQ
	Hn/Ws188/VoaIKXxelpkZhnYsGlDcfhlsise66sMiDqWy3SA1QrjrTCxZQrNIxG77BMEWKN0anT
	vzLdt6yT9DIad0IjZ9Z7CgFZX8sxWdnA=
X-Gm-Gg: AZFdTZe4UzPW33amEOwOLN+wWvPBMqwMz30y01rgY60S+VkUx8+FNoI5Siyn9odBlmw
	MdTChkUHt7N/iXQPxNKEGr8QDRVYCh6hu7yqCN5Fdm0d/HrpxwcIdscaPVYVeNYI6Su+INKFAk5
	x3Zr1GweTcjFpK40CpGGmuIsyIspKwItf6p7iOZXq+XHzHDSvB9hRokj1+WjSvDIzu6SYEXQcYG
	u+x9MO/Muay8Szexdd0nUZuYNHVVYwd0SB4QV7xJ+ydyj0JjXnIcwXXwVD/8z2U9sR7l4qV6ge6
	MMas5E5yS8fcnk4eV2k9l5UzTBjU7fk0oSvW72RxP5d6MFe4/SfBlZT6C3fYdZGg+r9iCuqqbEV
	rhPF+sfpc7MAvAOYW83jxNjwnXR/b0R/WlNQ08wpnShZOYVX3hh7450iIBhxI+VGnuY3iELNqFE
	7+IenRgiB86td8SU2+igIYn4UA/+Y=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr24203802eaf.63.1796297465656; Thu, 03 Dec 2026
 03:31:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 03:31:04 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 03:31:04 -0800
X-Gm-Features: Aa3M54pmsA4LxVhVA-ZlL74xBnpbgN8PEO_c6OvE5QKcngsvX2FgoTBgxvTN1_M
Message-ID: <CANOyQmH6LX+JXdv5urXpNMF1pa-RRiMYqGedUvE_AWeo31Zvgg@mail.gmail.com>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
To: kasong@tencent.com
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
	muchun.song@linux.dev, qi.zheng@linux.dev, ying.huang@linux.alibaba.com, 
	chrisl@kernel.org, baoquan.he@linux.dev, nico.pache@linux.dev, 
	usama.arif@linux.dev, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	baohua@kernel.org, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, vbabka@kernel.org, surenb@google.com, nphamcs@gmail.com, 
	youngjun.park@lge.com, ziy@nvidia.com, gourry@gourry.net, willy@infradead.org, 
	baolin.wang@linux.alibaba.com, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, hughd@google.com, sj@kernel.org, rientjes@google.com, 
	yuzhao@google.com, vernon2gm@gmail.com, wangzicheng@honor.com, 
	tz2294@columbia.edu, ryncsn@gmail.com, liuxiang.277@bytedance.com, 
	ehab.ababneh@intel.com, zhaozhengzhuo@uniontech.com, lianux.mm@gmail.com, 
	joannelkoong@gmail.com, kunwu.chan@gmail.com, hui.zhu@linux.dev, 
	maxmuzaf@gmail.com, hi@tychen.cc, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	ridong.chen@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E840E80010
X-Rspam-User:
X-Stat-Signature: 7ao576ki1twgumjr8udi89635qbrp3zt
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796297466-880677
X-HE-Meta: U2FsdGVkX1/AdlB21HL16o2BFSYgyfU3xp+CEh2qyMRSqXI1gBU2XY4Y+jXI4EOJ/2OVrf1NDydbU2hrtv5DTdhG1AD2WPeiBrIPQUZHrVdGQx5RQV5Uv5dnU3tYgrfkvrpID8IqIQ5E6uTYPx15v+0v/7Wn50OuItqrXCNj2yb+9g7CNWzteGtMOoickj5bI/MIW8kUevV1CuruO9kiYHtxYWM63EZIvh8RX7f52fbRg2p7ozp/WoO60h9sOYjIkRtK2OEU9H7SLFu0vcyuxay0l3DA9ZPHrE58ifI/Idb3HGF/qqRLO5Cdg3Iw6fiuNeKyGsPTeTgvotWvGRRMExUXZx9bSO81vq0AXhBYhJ3NMKe5caMMyArD85/JWz4eX6Ng4KmsRpYpdRXzkeKXaeIlURri7eY2PomJ2C4NJDOYAasf06ZN6a6CC4pPuipMorIfoBHQMnXoHbXSCsAMpwrNmMr6Ggjjc6K+BDuICLLSo/pct8HSWl+mmAxbo5BZawmnyxrxlYsmiCWtv+PnhMaoWIiE2PLM1RN9XhEGuUCnoN8IbploJLuN5BsiMaiCfebnugs+NIM7jUr5LRjY060uHKXDXF4s4QchEhH+8EV5HCBNm+wWtn092SK6ngmUoNa3dqYSG3vt5oE9GHOmk4JwM1TCq5IXAGsfbD2WXqrVF453tyHFF0zy4LlYPCehq7sxjbIotRj4QlyiruYa1VfFU8PaTlYdrC2tcZycueKLz9oIhia5h785H47rcngQePolBR1z+NK/rEPnkVS1Yq0XD/m9pcsfDJ9oZ2+0TadGqq9Aqhd4jn+/HJFnnpdIsE5bnINfkRNLZ6ih4Vb5ytgttrWDkAkTWKwh1tvsn5jmBzN173rLUmfICKs86Xj8+keGlcVx7C5prEoHoP3EgltfhivAGKxeI1R956xhcsNT/TzwXjKzEpFruzv0ttyIa5rNR08l+dQn641UG+w
 ZoBcG6/L
 NAdlRounB3b99ke4q/evqWZz8MVhGXSAUiA8XhtTbfqobwog9Fw3Qf7eINNlEcpV1U53AtRkORwaGKdqDW3UtnwoIlw7PV57M8QgNZLuQR4ULiiMXkzwfVjvP1swZBjSekHcsFa4E6YGx7lr9koWyOlPw1/8yWLyc7V5h5ZTB2pEQ+7jISecXxFcR9y9J8ijk7ujfHaHISN/DmyBsqnPZlNm1fUHgFIzEXTb4dFdX27q8E5EG/dNY3T4HXtWTa3Wph6xkQq7D8V7VHAmC5y0voAVbjrZWmw8Ex8zAPSI9hBia70snsd+Ud1y9rheZqiEu1r9lt6TgafkFIkfh7dFBPzxJufWJ6+5gkObJzZjCiDttE5AkiejEqCyvOUMoAwC/N4IKP3XTW1fmr9/I6oUAUq4jAxURY6NW868hY7bzTXKd6y4yih+aswupMcYgkvTC+arfZG+6Rha9GvBxwp8KT8KJO5A2GL4hcPwvFPlHiPkaC2ru+IcLSYZmgoXqShM64KfnreGGV+Z703pDnyxkvTiTrYti01nOVtBPcq2j6CutOGTm6efJadgWe0tgChsEu8DqZjrLhcczsL9NO798ac80psis+hPxO+pKPqV/TjZOUHd/5jW00gBiQofhk4A7iEo8e/vvSv3/PKp0TCe1reHLtS5VeYvIFsEdbPSH9Lzhj1zdqn9qmSek7VsNxQXJV1+NplNy21ttHcbSDTDNmLac5c00U4Z+wP8l4+cfYUSSjR3RHNvNSIAPDhn9fRBOb18KAQQvktqaaj71uuyFEzYoHkmfQwOx1VFDLhDwQbMxmgW07PD+lnEnwJu65Xa8fy+EjmD/lZXPROJHPgmr4dQSzuWoB7vGV/X8grpdeJaLvtL+jPo8fgpuNIbptIj2kvRLokUBnsTXF5aY19DjF3m+Ag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song wrote:
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
> From: Kairui Song <kasong@tencent.com>
>
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
>
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.
>
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
> mm/damon/paddr.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index b9d83e64a588..4104b8eb76f6 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> else
> *sz_filter_passed += folio_size(folio) / addr_unit;
>
> - folio_clear_referenced(folio);
> - folio_test_clear_young(folio);
> + /* The region is cold, better drop the hotness info. */
> + folio_clear_lru_refs(folio);
> if (!folio_isolate_lru(folio))
> goto put_folio;
> if (folio_test_unevictable(folio))
>
> --
> 2.56.1

