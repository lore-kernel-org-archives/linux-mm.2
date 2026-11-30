Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 279F1606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7uYoilS
Received: by kanga.kvack.org (Postfix)
	id 179CB6B05B5; Mon, 30 Nov 2026 11:46:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 151036B05B6; Mon, 30 Nov 2026 11:46:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 08FF86B05B8; Mon, 30 Nov 2026 11:46:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA5B96B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:46:54 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6DF82120B56
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:46:54 +0000 (UTC)
X-FDA: 85492364748.30.8DA8D9C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id BB2131A000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:46:52 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c7uYoilS;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057212;
	b=jKCIhd8Nob9CvYH9VA3/lFOfUyT7yVEmARtM4I4U+FDovRFUPtiCXxlm62mshUfwgUBMlM
	1j9RwQG2ypKF+tfDgvyo/S74G9kNptuityWJ19zfvNFKWsDXHOFF1yvEw0++YmJxV7Sb6p
	WBfNqyk26fJRw5ZwUCiLxyU+l+cqb/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CJku/0+KAoRoxPS/mrR63ujyEXNjTCN/3+WjqPW+h2M=;
	b=6Szpez5nrXVQD9gAV67jcMR5OtDH3s8VTqYsrVZM9YKivJ08RJJ4MdWE4AdQ6pBDalO27Y
	ws/tH6ZtzBAa0G11bj38vHpvm52XyHc4vkv8c5N8IMYVv5t6v0hqCsOhsue3s83rV0X2S0
	e5qmuWH9sYcgyY3ebgeNcu0h0t91VWo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c7uYoilS;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5645F62219;
	Mon, 30 Nov 2026 16:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79891F00899;
	Mon, 30 Nov 2026 16:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057212;
	bh=CJku/0+KAoRoxPS/mrR63ujyEXNjTCN/3+WjqPW+h2M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c7uYoilS1SnhVSRp+tELxNPJggNV52bAH994Kbh5Nu5GwnlD1LzwFPusXu0Pt83em
	 qPpWHqpT2LbbBy1PlFdqdohDJpk8ngIicGdK3/ZDHhvS/m3ufyFzfxw/DX4pi544M6
	 1eLAY/YW7HGHD7bCBw61xDm1jK1O1cCfLBoyKWMssvuEI497HMOmPMN8lYAu0oPLld
	 wG1RguVYWN67I0ndsf+750v84ANZFOngttuLF/m6gT+oMWsQe/aTW/FINDyMFxnXhj
	 cXuHhKpoI04zBdRgJi+/6jUSF8J9lM01c5le8lgr7pCYyxrdSN70V6CvtooFNXgwsG
	 LZl46QEnrl5iw==
Date: Mon, 30 Nov 2026 16:46:45 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Message-ID: <aw2oW55lFcJP8hyF@gremlin>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin>
 <20261130163206.944959-1-zhenwenliang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130163206.944959-1-zhenwenliang@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: BB2131A000D
X-Stat-Signature: xsay74onjo6p3cennsdwqqkh6tsfja3y
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796057212-887941
X-HE-Meta: U2FsdGVkX1/wSflADaM2AYXofluxC8pdqsR1OJ09yCMUAZUhmhwLWhpt0i93yDm7WoAUrU55SFhLEVmOb73LPRY3RmKzeoW9FpK+SoAIDx3ztQyDFJBZuqzbuq6q48ZjGxHfQaUf0ieMf976Q2ZjAw7xK9VN+1EjV+ZTzlKNojmgXgVHK4qb92aJ32fZ4IMTeX843iK84uequaNp0N+36vib5BQXJEKhamJOecEEpdh62GqZKNHJDztRnLKSQEm1HHt7d86mG/1UGQvrK3CiPABy+NxIzJVM1EFhgTauCOQ9E3P0ZDi8ieKXaRskeSA2hEUb4uJMdA/CH/HAZabqSiS3KpoF3jsePJirl7oGhCIdkHIR2JhTaqouOOKp/Q8CG88XiPL6q3ohayjjfGNoIdCyIEW6g54thckpvsbuAkRiJqMUrW3aVR9QTk6FCFqPQ4LvLiwbLy/qt24hVAz+WpAjQMeNmJj8J6Vr1BheuosgfQ5Q82CSgP/kLGAVfEYjeKqxWy8rao5/HU2ZaphtYFdxNONJYnRBFMzI84XMp+IAMvs0UJ/6k3WivZUnJLm86rJ69NtCACMGOUvvQFgdbfaxfn/vDWt8dzWinOeDiSOa+bIQPu1vCBK4Us20mo/otLwsMvL6v/8lW16TAeOdeKwcYYnNtrp0lcxwb6sjmIlqBHKRezhX1ZtQZ0YdQLlQ52Ux8u7ysc7yDNHbKBHLlWE97VG3ftGfghP4fByjSRAqCaRW9Xu4mSjq4pEQNzysNvFSSLSH0SB7QlVs53u2H/V0rDRRXli2P0flqSD1D+2y1GLIinijDx3UTjsIYXAIjV39NWckJPRfy9hra7pMqOqTZkl8aIv5CjXZhkghHceb2bZb4QfNvjd3++SHpuziHADePsN+ZSwHs4TVV7oeDnwb/P/uPcUuYSkwCfdXAmngJRvZYZwyW6XJL8LqPVNthoHPYU9heBK1wq+QfVk
 UGCj5suK
 tGb0uUnVQw/EO3aSy7NyMZ20elIU70ah6XMX+DjYsHoce2XE26ozpcaD9/b0qeS+v2Bmih7Nbm3tiavX33hPrQP/zuAm4SUUwV8QGypKqSeE5ZJjVlNfupkDAFBpylaMMEabx8yRV9gBwREPQK7jqDjaTg4v3Y14H4Fq9iYMFig+yYAfs+F6dRj1okb5wFuht4A2Hsnsi/RE91WK5MUDM6YyULrVRXGNYatfIyGBVZ211FD290nuAHU/hoxKt5CjgHeeb4sAkHB4erQwV8pVRcEg2iiv5xYOSuTY78u0W5NMMqXVmENvuQFkW6Ke/tVSbK5a8S05EroUt4YJmXiqBVqDA0rSQZeJVcdAzKhILXhBkVmCe1JtfLA1yr9h9oFzfmlLtoaL2I+RryCzmNZHKO6Rj22s+ZxUskkyILK+qWiDtt14m73cVB7l8DzAaM4q25dhcN8Ywz7/Lni1L5jfPVydORS02iid2URq8aYVko39owwcmZWMUeVzhYLb7dvVQEh6rGkGJWo0CDBqvkwfBHA/+GA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:32:06PM +0000, Zhenwen Liang wrote:
> Hi Lorenzo,
>
> Sorry for wasting your time on v2. I sent v3 too soon after David's
> reply, before you had a chance to comment, and I did not point to it
> from the v2 thread. That was my mistake.
>
> Thank you so much for reviewing it anyway. In future I will wait for the
> discussion to settle before sending the next one.

Don't worry, you waited a day at least and I am possibly suffering from grumpy
maintainer syndrome (TM) a bit today :)

Thanks for the fix!

--
Cheers, Lorenzo

