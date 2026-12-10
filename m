Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B66F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lba96qlV
Received: by kanga.kvack.org (Postfix)
	id 189F66B0747; Thu, 10 Dec 2026 03:55:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13A1F6B0749; Thu, 10 Dec 2026 03:55:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0299D6B074A; Thu, 10 Dec 2026 03:54:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CD2426B0747
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:54:59 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 609E11A0634
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:54:59 +0000 (UTC)
X-FDA: 85527463518.22.D953D64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 87A4CC000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:54:57 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lba96qlV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796892897;
	b=DpY9A4A76JInTcDGaq3kNKSo88ZOuQHdKF5fBy7NP5G62Rf4pHDUmaxBZlZn4SIuDNrvsg
	tEPFfwxhrYqmZ2748jIBAGrk1KpjvtHGSSG4o3+G3BysQrphCG/uUvr8N649O650j/GlD/
	YgL7w1l+luGir80S4H8vzuDV+Ml8rX0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796892897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4DtCYEcJBQxHplDdqhsB8VR73n2GkkuJAuOm1cC8vTA=;
	b=ytZBKkm2gwVIKGSSTnum0cNIkOoiLRGYuvYY/GuSSozWsSNQoKpgeQKOVCe1XLiC+aU+m1
	ZqM+qN1xlRTFeWdB9ZcaVT6D21eEcb6S+mjVJ+f7ZxIsGOjG4KBawfaZpVGfL3wOzCgX/+
	ZAqkG1NOrlSVLem1MA8wcpCbOZYpEKw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lba96qlV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D86EE40631;
	Thu, 10 Dec 2026 08:54:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABDB11F00A04;
	Thu, 10 Dec 2026 08:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892896;
	bh=4DtCYEcJBQxHplDdqhsB8VR73n2GkkuJAuOm1cC8vTA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lba96qlVDIpwHvD2xndL5SX0zVQvnqwkM6EQ/DPvNRYXEosTLmRUNGYv64fmRI2Rt
	 2R2kKRSYLRHJrBXRESivabzfhHjENx923Gk3m/G2blxUum6axW7OYg5cLHGmyFWDQc
	 67c/Z/n0Ib48ZQLop2hKD85OV9vGD8VYoV0Uugttr62ebrSgtYZE2ZAM/QiasJP+tQ
	 Q5rku5R/Ji/CZTEwGBffpvmCDMBqEO0DRXtPI+4TpUpkh+mhp+5Hg0JeZ12fzIH2EM
	 Cbl+VaAMzWaiNr94gmuWhQ3cFMZttF6SvKKm1kt1JcAD4qUEHvxWBXhi9hB/EkReYI
	 MnKEBzeNHn7lg==
Message-ID: <e8883468-f548-4b70-9927-d398ccb8ad91@kernel.org>
Date: Thu, 10 Dec 2026 09:54:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: only set the refcount after fully preparing pages
To: Zi Yan <ziy@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <EE9A725A-2C06-4872-BFE8-0BA7D905A616@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <EE9A725A-2C06-4872-BFE8-0BA7D905A616@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rrukhijsbt9764q4fbq45cg1djam4zup
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 87A4CC000C
X-HE-Tag: 1796892897-418591
X-HE-Meta: U2FsdGVkX1/qTHOuBoWzMo3AWWZxfr6T1mnJioBkKvIStw5ELwcySWmmsvNMhB+4ArlkffnNBjfV6kNUPhHDDaNxHDWtUf3m0+n6/OE97J53Frn9ehSpEYmdTJmgZmNHu5DzWueaG8+xHONpUXlejv91Ebn5/MLftTcJ8qowm4QpIlXmzZSx93l6FXBnC9ViXHQM9X1vqSnuktajRax/jRcb6GXpBxWfz0dD3EjMOE50JBXXWAfCnoyL4A0+lEk/gXvF39/JFvJEkDhlcwDKB5aM08couYP7C53SiQAB1k2odlbMpCdew/sl1rnyG7FOZ0R+glebQEsAb3YwTnICsU4Mu5klVFEUxfSFR889tFfiwu8iaZzKRZaZ2C+yrinBuMCT52fkh17QYrqdxAnXzpJ9Ts1sR8AHZn8y1TUQ9O/SassIuJ/ZHPKvaW0DnmkaQQ3lNI9Pm5rkdtza4Z68BSqK3EZaVXr09IZLzL3EtoOHTncnmqmjU8k2FjL8II5WDPk7H9Y+D3XkO/CCdg/Xr0VCLwVfjklY6q4LRdiyjCBM6z378EpggwMS9eHtk8K8GMR7QL1pEesxACK0WWrtSmd15wVN+GqY4eY/VA95qrOJn/N4PN7K600Q0eJyIfRiLt9vjPf2LiH2Mu24JqbCw1la0E/fGcDrQ/a6F4j8Wzm0gXKeJSL2Ru/Sqhq6nmQu4A3hyq37H3H6OyZgeW66DGE/UjX5/eXobSiRvWtEtl4qSZRd8xA33Ks0JenvUy3esY0N/yNn3yfBCVbBmovipImLIzzW+pdb244ObCiohaQrH3rqkRR3XW8z7iNZHJEtuGjHuhVvIQK7VtoUq01Jb5hACfuSyxpZoBkIHdYs5+iCnOgyi6tYtYN3x7IcEBvwu7HB5jF712P4t8to3UERmWpJZT212vOzki8dZmHmT8C2xTJPDDNn6NeHbsZCcGNd+ZtLZzuNH5yFe5sryii
 nka6JkWD
 e5BN15FaqSTq/sFWv8Lb44PeDryGHdT0IZ9dRM67xL8CFXMZO/KQMctjT17m8MR2FEWM38w/FnQvtv5uo54hfjvYBgxCkaTJdWGn0quDU6tyTs/tI5sQd9oGge4235vs6JZi5qRTSP0VOXXGalQx6xdYPjvwroJbaFXsdEYmfhfY2HGXE5AFSQD56EEa92UaxS0YLyaBqFVjn+iRmbaNMBIaF/mWBK2r5Vgznrocqxhi8uRkFj4c8ht6ozh3g0l54hCgCPDOr0WQfIBQU9Lz0GfS75niCKG8uuTQ21mq17+9NEZWuE8qxE7ZV3dcBtsN8cXXa9mnx6rNdiWWDanubWUPQWTuTqnP8J5hU7SSVr2PO+n0N1mYRNFXELQd2f9J4Y4fHzErtxM5VJZ0iBTqqDGuk7IwN4VFoukKc3sQpWhphK+8aAUoQg65lbDD9zLaTU7YD4F1zitbGmYVpBpWS4hd1H7GKszd0NtMnGySpPvFG7EY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 22:25, Zi Yan wrote:
> On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:
> 
>> Hi,
>>
>> the issue in #2 was reported by AI, but I concluded that we should do
>> this properly and always initialize the (compound) page / folio before
>> setting the refcount to 1 and allowing for speculative references.
>>
>> Patches #3 and #4 are consistency cleanups, not fixes.
>>
>> This should likely go through page_alloc.git.
> 
> Is this going to be landed in 7.5-rc1? I think my PG_folio series should
> build on top of them.

I guess we can still get this into 7.5-rc1. @Vlasta?

-- 
Cheers,

David

