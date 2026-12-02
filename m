Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5857606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdU1Ew+H
Received: by kanga.kvack.org (Postfix)
	id ECA586B05FA; Wed,  2 Dec 2026 08:06:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E53856B060C; Wed,  2 Dec 2026 08:06:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1AE76B0628; Wed,  2 Dec 2026 08:06:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AC3E36B05FA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:06:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 30D5F1202FC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:06:25 +0000 (UTC)
X-FDA: 85499066730.07.48DE1FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5B7B92000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:06:23 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EdU1Ew+H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796216783;
	b=FlLTTsU7eFBPVwVOZDaTDSbzdiHXdwBgMfPlUzeTDOrqP5P1zSI01exXB/H9svdVg+oW0w
	KhVkK8LTrxS4wFDMDXhOVi3VPUh08YLyEjB+bkj1+hicpvO2sEMBBZkYOjIe/E1vuXKoCA
	isNfMl9j4V7Hk1PELAVpmpt6wC0ztQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796216783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sJvlX7qMgGyshsjmT6D1ylTiOjBtl1F8AuRF5hnelj0=;
	b=vpAtf/PdSu70mpwiTAdwkXK/dEHnd8OXx6WtaTce8neGY7l1Tc1HZJXVS7rCWwBxlq3O4B
	IY2x9HK1mCFuAXKIsWlnvvyb2HWso8AXV7j6ueNF3zfIuoEmcOIibPliaW50t0YqRSEBsK
	h0O5ch3MdWDVm3tCfzhxxf3FWy+WyVE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EdU1Ew+H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AB4A41706;
	Wed,  2 Dec 2026 13:06:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7261F00896;
	Wed,  2 Dec 2026 13:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216782;
	bh=sJvlX7qMgGyshsjmT6D1ylTiOjBtl1F8AuRF5hnelj0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EdU1Ew+HYaAvh9lx50qTdLX/cpT4Meswvgh8azWSOvPFYvcKgF14Nup7Mm/HpSmEQ
	 MtPN/WDTYW4qUI21YKZoe3uHccEfVwGgGuSZQy7m8F/ZSlTTdW43CQ/rxytbSyzio4
	 J9NMV6DmLjsONvkm9WyIEwqLTXCf4cKOU10+a+DqtCCfcFEUXWuaHkratCsx2XS+MT
	 TjN8SW1XzoU5lf0ftDIrOl+9SipVKra3LAxokBIG67o8lkJDLAcVLAhug+Fl0nXtBm
	 o0qN/yLw7zRWh3Iw3oWpNxotkZSiCmgUl6OPXUWH+KWa0iVUfqvr/q6fA7+chq9yQC
	 ta5cAAsVI+d9g==
Message-ID: <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
Date: Wed, 2 Dec 2026 14:06:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/10] assorted oom fixes
To: Michal Hocko <mhocko@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, mhocko@suse.com,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: h7badbr5qw84oxgcwn5u8i1tzjgw3ctr
X-Rspamd-Queue-Id: 5B7B92000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796216783-340452
X-HE-Meta: U2FsdGVkX1+RMT8DHFVdMGGqU/qfWUm3UUsqPIaZ/Qm6xAIz1VmNtMYDmKbk0TXxdFSjlNPY1gmO8Hf2ZZIvYwfh6+ujSGjgLELdgpDTZd4MipfeB49mKX0kZpBT+uA2eGY9fcMCG6hCnfWdH/tNFa+svJ1FaI3xaRi7tp8LsK+m9SkLxcqUszJFjrCsI5CBvdRvkgR+D5IKW6sDVjIu19ArHUK1W2U+yM1G157zVhtmO8SP5ThziaFEsY0vXmsn/g3+yIn0P9MD2M0nXG67BDCpD4HKGW6n0vAeMD3E+ln+GCRewat+aikE/2UAhc1zrNF9VCVngmgScb2DJtr2k0eRpMWP9045xz7F7fYOH6kOAeMR7EXDqAcVPBGyZY4fYEcVutmqwc3UQ5EVI7TrzgwrXTyi8F3b45QzbUmT6HfBfmj7dY+jbi0kdCKbO1JSr+bp8K4Cz5uZNd4foZSaX9xqG40ZhJyVn52LKhGfMadyVmVkcwEELtAYxqVNtmSc7K2ox9TGeohegBo87nOAWN6oU16UpwYhVTCTmxAp+4vHAvH4qRSOQ3ldGqBKsMX2gFXQnKbqy5MsoH8gsekX7ySA4b7ndln7f4DEp7zG/LKs9prYdnS7UcCzrpMUlrMcT3xAeWzy5qe8ECtoJC0aTUhmDt4kNM5zP3wO2DsO1Ci+r2UYTMq7ZLt+xdHPDIAU3HShcgVMyAMNZ0+t7f6ejDfkMlQsUma0+hNC4FHjQX72iebA+Ae7hjSnTOrhkuyAAsZRw/afIXJrHYxwZk1heYCtJBVNw7mPxyegtAEt3JUrZNJhFgv7DAMUggvPQ/nhHGRJ9uLfWzkwNmU8DqOV8JdVPPiuEVuLdXvmfIQbq8lhOSds21ewFGS/oT5VE1wACrAJLz26M7sAlx3jEMneY4mwOUCeLB4BPSQqI7EPhivVoBiU68I0ywTWdZxresA6ZIABVFSGSBvDkaVxhyt
 ZaYEeZMa
 KT+qV+IuG9hX++nb2bBrjOuMzOPb/14F299vI+Ca1GIbuwQEIFOK7+414X2BcGunY340XUh/4zShOzthPrmvUeaf6Nk366tMpEK4LvHzLy1e2ojflZ1nPQMsfUlwQ052dA+M2IDCbezoRt1VFXxTcneW1jZ/wD8MW4+eXPwmb4baQHImzzOsrMl14SbI/O58fIz0jGuM30YbLkQOGqdqR1zOlB1yjVn1Wz2LEN4UcrV5+c5EBdrZIASWsHz5C2UyqOZZ9/W8+NtTwqH6jUiQ047w63pRd4yAaKe4I1KbBrSpjxcksHFBhZZD6QX5CBenEQABmOhy2vfnTJr6JPYMshdTBATJHolQVnTA9CSh7jg3NAk9fpEHU6fSozf/udataMWbrgc739h1aEiOc5EWVrS3v9wq8tNG+RiPXV9VChy4Xmcf9vAvbq3ICi/xhrRqTci7y7GSNWiUdg1ucHKvezzuYemIsh7RS4wa1GkBT0UgOGpc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:53, Michal Hocko wrote:
> Hi David,
> these are assorted oom related fixes. There is nothing super critical in
> there but the patch1 is using a potential UAF for oom_disabled (v1 only
> feature) situations so I've marked it for stable explicitly.
> All these are based on Chris Mason's reports so thanks for those!

Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
stuff that you could take through the memcg tree?

Thanks!

-- 
Cheers,

David

