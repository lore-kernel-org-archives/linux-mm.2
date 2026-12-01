Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BDBC606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSidkZAZ
Received: by kanga.kvack.org (Postfix)
	id 51A4F6B0654; Tue,  1 Dec 2026 12:51:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CAD26B0655; Tue,  1 Dec 2026 12:51:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BA976B0658; Tue,  1 Dec 2026 12:51:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D48A16B0654
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:51:11 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 753F3160F7F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:51:11 +0000 (UTC)
X-FDA: 85496155542.03.2BB3E8A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8FCEB40002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:51:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZSidkZAZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147469;
	b=Xm7pc2T/dh+T90O7LOYgqa+JpcEk+ZHQyYzEqjINtYQsElyBVnYriPKGAxLTCnFtLw0w7m
	kv2JD5+JPjMGfVkqIBSgd+3nZZGKUZoZ06gK1IQk6+l/1Qd5lr4mHAu7slxrF6TgMJFQfx
	9OqDFbthis4m679EuivB1UY7BZqhVaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oi+bY4NyHAldz9PJMXDokkCtVzcAvrGk5bXJmTvLkzQ=;
	b=hF36m7itImV5C+P0p7Gay1Pb6XuG7FmVjmwV2LVifQYfFXLMcRhxXvV09gv3MX3tZUFo/a
	agMtPRRpAtJ9/flPsd48isdha+uEdkm9qU/ZrcNjqRJj3bHnmNo1f1WnoQXUeOdoa5j+SZ
	oQV6x2RpoRVKzMAIOnSLoXiCv9z93Lo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZSidkZAZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA3BB419E8;
	Tue,  1 Dec 2026 17:51:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412641F000C1;
	Tue,  1 Dec 2026 17:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147468;
	bh=oi+bY4NyHAldz9PJMXDokkCtVzcAvrGk5bXJmTvLkzQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZSidkZAZrw7ugj0flvxo9xTivQTTJI4V8v5HgQ37ZDw54kJXZYcuJlfSKNOLCoBam
	 XOEzz4FAzI5CwhW5H8bk5vGX3DrDPFkM4COxgLkTabuLvLS73IlcyOB7bGVi271ACw
	 +4l+RQ7+xMvq4aDbPMsN7JCKuL6vwdiKTrgRk3krJj2dllcMxPMeG1g9bnNZfRolQx
	 NsowC295UJN66IThyhpJQgsZbhzffUpQG330G5aBMkfD6qJnp6/4g6h1JxrrYjrYjJ
	 wzMa1dJmh2+uieXoFBGpczbMbuR8Bw8OW0htj8A/G31Rb4DrQaBspqrXwqcuGsN3qQ
	 Wil15qgn+ulAg==
Message-ID: <2e59f6bf-d24c-481f-bf06-3065c4cb51d8@kernel.org>
Date: Tue, 1 Dec 2026 18:50:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
To: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org,
 Muhammad Usama Anjum <usama.anjum@arm.com>,
 Sohil Mehta <sohil.mehta@intel.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gu57z5cyqx8xmypyo14ox9r73guos5ck
X-Rspamd-Queue-Id: 8FCEB40002
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796147469-161676
X-HE-Meta: U2FsdGVkX1+BcUYGm5RNBg0UT6J//N+/cJYzpPAdS9G9mT8Y4gGgVMizUrgAn7fUzMR4V79e1PU9CIaVVKnFj9D1QzzLTpnTb9fJpYRHNFsN3e6Lr1Hg40fEeqTa7FlisqFACYnpVw+wWWQ5HhmJTaYT/amYB4ka9jS/YBwJsPL95DSCxDEvSRP1gvdn4QeN078cHI9ThQbISjyeYrcFNnDg9chOUYNxCmvsZUM8x7JaqJbO/d4oi0ZtDmXSV6gE9bqJ2WVNfGytBOIsMTtsydbMlwOZb8TVUt8ovMAbvQSLsCpmZhDQgxXc1AOACA0xAHaLC4UO1/o4xDDrLN3QU7vSPnd+HaMNdGAOAOLbMvzW7HmQw7aMnDKQ5nRobbbPL2c2TGtKBX1UPJC+d/XD9XPBFM9UrhtCkA8D6XGMjDESycWkTon8WmGTpvC8fujkc7OPMnHbatopVHhn80lnFRcbYSClEnyZ4hxQuCxWNEwaM+6kXJRurXyXQ94OYEG2o2/oKw15+aUFfKHCFQ6kM+R5q+RruDZ2nT+p5U82AueSIytaCjWVLGaTqHUpI/JHPbxjAUP73ff37HXiT4UnUD12yJGRYOlsl5hh6r+e0xiaE4+1fBcai9vttCYHNMv7Ha5h5PwMnn9wjatKW9hpmcF6IG8AlEsEJ1tmkwyU9co8FTZJbXI8Wff8JDbr08taIpwRCe7TgoWtdHVf14sS+JCE7mFGbTUDKscrK8X5hJG1jPqi89CoIQIsvoK3ZALyx5IPR1ybq9qymY0FM6w6W6LWkZWkwWEXr5ZEccTsR37E7LTYACAZWmCJKuZix4v1y0gzd8JYnsKF8rypiSAS4GWD5degIfxycl7J5GF+nJODmhC1x6ZZjxopTl7o7Xji1FYoCiQQD0CdV0PFy6UesUA8i/c9ODQuQc+0EtcB+IjaDs+Ek2Mj5MYtYPNaIlVlYDr85aZtiiUrp259zc7
 oGi2KCzD
 GK4HJ9TKDpmbIyyCSvPq+1GSx1pEECp7GycDiAUNEpnV0NsABi7EKkuW7ivtJaS2Yyzdr08Tf+GvUgnggs2LuZ0GnwYdhP7xbaxeJBvROnMBxa7i6nUK5vKWcq9VSpf10RvBEvkh640QS7UZiwjgxDT+WVAcrXUR1l4xWuj+ch+znaEjjxQNZzFTMjzVJREG+k3TRAIhd7UKevjozpUed91XkYMKq/zqz1D4hpDmmdjirx0yhMCahM7pOIVf8HIJPJ+voPx5m+3gbJlCJYgYxpl3LhMW2uHWh6quhjKCNgNeRmpmePIe2XA0/ruqQV/8E6lwvghyD04PD3MRc/eHjTLhWVdQtxHArFIAA5/NY1Ky5THYvPYk4anM4jmLLer/NAWuhe4HnQfNjdV7Oe/H9Yq20pr4CWGRIwOQj4JO4jxxkwSRXYeLNwGN/3ywjan4kiOp4p9YVUzulLeYhx0uf6mSKpCBKjgzOxe1dZgfMmxRgHXKdyiDl1jfMF8onehIDh1YRig/h0bTWEYigpeCKmfbuyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 18:07, Yeoreum Yun wrote:
> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expand to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 
> This issue was recently reported by Christophe Leroy [1] for ppc32
> preventing further code conversion to ptep_get()/pmdp_get()/... helper
> and the same behavior can also be observed on arm64 when built with
> 2- or 3-level page tables

I just sent out Sashiko stuff. You sent out v4 just before the embargo ended,
should have checked there.

-- 
Cheers,

David

