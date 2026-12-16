Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CF9E606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJWmIOoU
Received: by kanga.kvack.org (Postfix)
	id 9E6C56B065F; Wed, 16 Dec 2026 15:29:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BD786B0661; Wed, 16 Dec 2026 15:29:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8AC626B0662; Wed, 16 Dec 2026 15:29:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6B0FC6B065F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:29:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1255B1A0687
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:29:14 +0000 (UTC)
X-FDA: 85550985828.10.0900BF8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3FFA64000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:29:12 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NJWmIOoU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797452952;
	b=Z0XiN4bsc67QtoeEnDPknYNXDOebPsCrtREdjObXAdJauu8cbn382vglONvyLnT42Zl+x4
	jyNpCbhsU3UU8VpNtA7tkNc8lBUdBCJW/vjW5r10EFPMbUrDb2DnspNvdYlvWAxtM8b84t
	h5D6keQqr502K5AtOJfYmNs7lF2YZXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797452952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SuPs1UKB0zArcoDlvn8vF+IUjq93HAIM7XGehjwYsZ8=;
	b=4Kx4c08N9QVScdAmRgSNSGHK9JAY8m4DFZf36A1+gA8Z130JfV9c0CQD5oSbwbPIMkKFrd
	NO4KrXwYGEOL2q9PUtB8FjOE6BpiC8RxFt/4370FNFfNPQCJuRuuuABKuVX6Ls4DgcKNxr
	XTGzaCujNX6LoUY3wym5IUpoxnMR2bk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NJWmIOoU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BAED415B3;
	Wed, 16 Dec 2026 20:29:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CAB1F00936;
	Wed, 16 Dec 2026 20:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452951;
	bh=SuPs1UKB0zArcoDlvn8vF+IUjq93HAIM7XGehjwYsZ8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NJWmIOoUHLlAa3nEsUBC6QNDX+NvX/FhW8fX6z0uhhrT9HujqpcqPX10h9VLy8lYs
	 yW3b5gCZxE1y4l1EnAkhL71Kxr7J1QuEzxnXWHgghjh/HPdfTvFCPIEm4VLN9BsHs1
	 KmE4tRpsgpPG44KH+QPNvxzGzQVHoJBQrG3S+nC0aErTQ5d+CUEl2qun5iFVSOxtzb
	 3G1IhZrtiB1cn18lnRzcpsRriW0cTkE0YjVXGmLC38XZXM8iy2TY4MJu5hWoKQGAbq
	 5j05Zujo8gWHw+cjJs0vY6aoIN5T85MdZL2FlLhJILLrDl56ahyEK++6Vi5+A1FoWG
	 eNPRKhCFBtzEQ==
Message-ID: <9ef75f7f-f0ad-470d-b787-ebc70f880087@kernel.org>
Date: Wed, 16 Dec 2026 21:29:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal
 signal
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, =?UTF-8?B?SsOpcsO0bWUgR2xpc3Nl?=
 <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ppay41gs6j73ywzem3twdz6fcfcq3kjg
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3FFA64000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797452952-95501
X-HE-Meta: U2FsdGVkX18ahl3Fc9I3ajodGctCpAY2zf+1aMk80/sBCOcOaReWBSLGfjSPoXZr93AsGluR3Z6IppWCVwwGq25MBSZf10+e2piytELqwzDfXpnjTGD1DEx3udWVIwUp+lLptU6aCecC09qEPhLoJAZ6xrtdD7HWOIKCGbOAsG61sP5yaF1HB5vXrrWEkCJkidcamBbOQSxy3n4jK77QHUfW8Opwc3KXevfBwdrNzpJ7Mf1SHDpEs1NryXH7VbHwIZy5luTOejaW49HPHt0F0Yc89dM5Hxnd5bkKvsXbaE0BfOxRbd7v54+6xnYsWKXle9PQqjSwkyPpyxyhFu3ZEDGx4AF/4Etb0i7si8YD1bINH2RLfgp+ZqvCcKmC9rPBlB6nvvbZuhQEG068/eKe41fR2AqMagPSiJD9VCPk3hUgDrjg1biPQztFcvHG5quPEbManPpatmyVSXDr8O8JDMuhb6cDRIjkm8Uwar8JLbP2hCiFiP+mi5Jk+n4ehJsYbGZxxBPQBxM61J01NJam5iKnOclC007wrTQf+Mm42LVO/2gkr9w0Zvgk3KlCrYiGn2PVrZzxu8O+aOkXGl8U+H0dE5yyStoqW7ne8SHjQAQ/Vx3maF+IpUoHnT6xpkJDBVLTngyyACmilUnWDKtFFziQl2HIaGbX2s17GudcLrvCd36C5+VPnBPPWxMJHjKIBm+AMla3PfiXaMtLz27LLYU9GJmk2Zyp5nbkEISAydA4vIPlql5jJMwtbvExiOjUFlglKgfQNSuWc9mKtVW50PKAu7SB6tWUfArGT70KJU/Y1RJs35fkvnw6rmBKjf/hUrW4ltQu9UBbjkd4y1qUauIrV/yRkuoPYCYflPZATZtLPfW88C7PUwf8tKdWlrjD8KiUgUbsJtPLAqLY+IRhACSMFH0IU7kJwNlC6LlE7OIyyrGxUaRqaU+GCrRVmcW+easuRR/WXdbmP/b3ry2
 iv/Jc0wL
 EXaNLGFenVwkSSX4IgLpz9KPCdV1o5acqcaizSvbJv6X4LGh53eHaa1lQXiqW0S/zn3gwuFDSuwMXqfK2/EJu2zmgZAT+HdbOA9rCJtOzWHRgeIi4jtlpk2M6yUAKzBJyVnX6R/PVi+NtkPblgqZ35kdinfA9OFl6izFkPeX3cAIfkdW2gipgzq2KOpbCq/1l4L3cihiTfp2sf6mNoUeqRC8OrHcvtWzC8qx+KjOV+e2WdTGBfl1tP2ki0yVIZShnckXsQ0UxSsjtWnsflY8jvjJXPkV36tVzAtjZt4bAUvR4rYq0LaRqXslDDjgV+ce0Nz45HoRVD6THJIlvt7TkwreokRT3D51Jvv6w97EhoaHGcHLabdODNzjwl7REGUk3sXmizOxD1gpVDpKUAsTFfKiFHNN3LV98lsXMYYNvRs0mkwWZq8hYqyqgrDIYAbkjp1Zi2hTBKRCFcr4v9mBNHOXL41OYlB569lytIOSlaCwsSaP+kQ2YqGxKb5bj0OuTClWGM83QnWgrK+Oyza5slLYqhfs8Iw7IM3IsUUsplTAEIXPWSzNLyNpwnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 18:52, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> madvise_guard_install() walks its whole range in one go, allocating a
> PTE table for every empty PMD entry, and nothing in the walk checks for
> a signal. A killed task therefore populates page tables for the entire
> range before it can exit.
> 
> Bail out of the walk at each PMD entry if a fatal signal is pending.
> 
> Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: trim commit message ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

