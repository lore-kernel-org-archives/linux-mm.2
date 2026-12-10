Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFE3D606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnEZNnmU
Received: by kanga.kvack.org (Postfix)
	id 74BEB6B07A5; Thu, 10 Dec 2026 06:44:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71D906B07A7; Thu, 10 Dec 2026 06:44:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65B546B07A8; Thu, 10 Dec 2026 06:44:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 436FB6B07A5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:44:52 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C7C3080416
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:44:51 +0000 (UTC)
X-FDA: 85527891582.29.8BDD29D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4128D4000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:44:50 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnEZNnmU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903090;
	b=EWnLHRdJ63OwNPRw2J5D89W6bGzlgN1oqmhmpRrekyNiyiJsjvWWId35fW6p29q1QkHROl
	ZwNgGnessz4ZMsuc5ysordz9X4iDsBOaBtDKOAt9RK+luYREqaZzah+BLnIvKvg3EiHaF3
	M7jXm86B+XGxBwZmNmeC7is/XhWACr4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903090;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YgbWc6gJY1IwgD78nPkpcYgnCD51CWHUKYUze8XiCqw=;
	b=WM9+tC7Z4IyfptAltSbKcBIgJSRwMbvEKdPlkuydsioo4eUni7mNY7ShdWwnfhuTL/8VAk
	scKNH3qNzRK9P9lTwNaceYO/xXT66xtzPbP1Behrq0tP1Bu9Myt3BlBy0d7DjH4TYy9TvI
	tpA+7npnPal/l8SejsxxZOSM8LEFqbQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnEZNnmU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66A5F439D4;
	Thu, 10 Dec 2026 11:44:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F501F00936;
	Thu, 10 Dec 2026 11:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903089;
	bh=YgbWc6gJY1IwgD78nPkpcYgnCD51CWHUKYUze8XiCqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnEZNnmUjfKHoY+270JYHTtO9TEyP7GCrB0pMeu+7ky6d/XOiSyO3taNKyEij9SbR
	 45Zs0G4P42qTalhf5NkQc9HBN8YsxYcnQWV90U87it13FWC2RgGY+4geFOb/l+mMre
	 8kvz5SMhgxwY8z03RR7R/7Ol+AOTljtWzTaq7qDLfL33nhlMD6J2IM6PArg5dn+DCG
	 bfNjHclctnJINQbjtYd9+M9NVg2wzaey1R+a71BuOLXGux50kSIWfG/zyZU+qCQhaV
	 4xqI9+ODxphbk4p7hiYtA0/yjBD/3AdPI9xd/422/HZaTyWfzMYBtc5oZCrG7Fp4Ll
	 JrTowoNPVyppA==
Date: Thu, 10 Dec 2026 13:44:38 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqQpqETfz0db_qO@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: jqfce5ddimf3zybn5jmxcmyg9jypgbde
X-Rspamd-Queue-Id: 4128D4000C
X-HE-Tag: 1796903090-579286
X-HE-Meta: U2FsdGVkX1/vYqOJRX8ijgRDx4z+UQM+NNr4lMuIqVED0I0PYtt+PzPPcHQ9RvOrBGYcct431QFZe6L6dnokzqOevP547aNyuCcb7uVcpBiBeyUk8rHaFXIQDctLwxR8+ZYz3kFHq5bIVU3rS7pISnrlzapWop14YynjCzvg6I3driu76K5DyRg4JVe/9xpLuVMzrCZQkaaE1VGJ13ZpEKgcU0LYvn94EO1Qa7PA0qlFMW5a8rXuadFo4EGz/J7qz8MfrpF/J2bj/FR47yNz6DuYdTSmQEjOnVCzASHpeVHOO7Xu4nQYxW4QVl/HeGo6enq6EVtaIlLpCjZCAjEN2qULaIu41qTcCJBysiVmRBT+XTJMxb+SGzAnbykmotbYIVLODZJxcSq4IajiLR/YHYLhB7mYFajNlp1m/doQ7fsfGrMaTdM73NHDa4oaxu0pZoRvGW0Dbrpz/W+4413ubeTcR2iD4CpkAYU37baIYFxLxck5JP1go2EFAKhBCce8wTL6qds6RMnYnf0xuU/5c4UTFu3nTa6A3IaxBLHH7k41NKdtPQ/4xHYvzGc+GJn6MkVWtiZnV0p2Iu0uRyXrGeNLdxyDquUyzoQLniHuaKUeAQLCNDgH69anhx7HAIobfPNT3GFmUsoCJtdanZeNzwyNVi6tPBhIxkMTXDujIrHJgjCliQRNnWp/LTMJyVJbwikZ0eIDptK4kEzIXwfP+ftDaNZvelQZI9+gFaY24rj1I+nyjT5CwGF6TU2Og07ZO/GVJ6nBKlFZpzs5AHf+P5yL3540G2pq4zeDAKwS3lUhOeL1mQ/lf45f+GDY22Iv7Y1Gu636HAE01bH4Hi0BAxGJDp2VGQG/A/PRH9UTQRJJBoODkdBddTV+4IHeg6/eCnLneIHhAZBD7jvA6BXpyV6BGLOpBRfz5x+shuu9G1ka85dKj71y9BF+ZZkcE5uuUA5OQTEbmj5LWVEfYuV
 KrZozDvN
 g9YKbMqX09GcTV9V1cWp7AvitDRSJ4HCOnr5KYRvWKzbAw22+oS3NN6++/yI6huxqM8DsE8LxD/UMlYGEtV7hgefXl43th1eiI+9+c3SWhW2cEGLzN/O5ZvPq7tDJu9A4pXtkWufN207LWROdd7ipXA2+lf4o8iuO7v82oaeOQ7KCivrYtCPp53tbb9YSRLNdhX4ixR4RLZB4g/rvIXXFZScDB2OLFRBkEQ8+xw1LfuPYSKzo9qnBuY/bmwNS4psyVcUvmlAPl1n/hj01R10FVQ/rduaSPu7rYEge/aC4XQT1VKID4EQxDV/D2u5I0QQgWtyFMKEdEjEdcStU5oBV6hEL8MNUNiPPs9AEUNzcC5kQnKI6DADwz0BJngaUauiYWTROYEDj0r8KHx3otXNuB1soFpprq52hBoDCI6VszxXiErjStwiMCw6+V400C68MrhWgKAfsqsd4jWwKNvcyL/MRXO47z7kv/gvsVvNARPHANkgZxxJAseZlg8ca7/52eUdiIwwhe1YDmBwKOzZzZjM4CubTeX3tymKH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avi,

On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> KHO requires a bunch of memory to be migrateable. This conflicts with
> applications that preallocate and mlock the majority of system memory;
> they may start, but any reserve they leave for the kernel will be
> shared with this reserved movable memory, and OOM will not be far away.
> 
> Since distributions are moving to default KHO to enabled, add a way
> to back off without resorting to a lengthy system restart.

They really shouldn't. 
Which distros do that?
 
> Best regards,
> -- 
> Avi Kivity <avi@scylladb.com>

-- 
Sincerely yours,
Mike.

