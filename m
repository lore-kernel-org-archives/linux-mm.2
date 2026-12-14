Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39B11606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcvfeDel
Received: by kanga.kvack.org (Postfix)
	id 431776B00EF; Mon, 14 Dec 2026 01:46:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4094A6B05B2; Mon, 14 Dec 2026 01:46:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 346086B05B4; Mon, 14 Dec 2026 01:46:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 13E026B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:46:30 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 92F46160270
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:46:29 +0000 (UTC)
X-FDA: 85541654898.25.8AF6AFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 060D6180008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:46:27 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JcvfeDel;
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230788;
	b=56FdyqnlefoXFJ8buDEGo7912LT+g7dBQ/ilxfUG/B4+wpmG4qffpUeTTr5aCbCuy0kWul
	hGku81MssvI2bsYAc7lyldqD8/Chsr4l78lLroTZcjDtUUUK3JzScdd9wTh76z+/W9+67D
	9tDrDdW5pe4msUsCHJwGbkn3bTGZQdc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f1fOn93zoE5jLGubC8y5K8B4fu9vJ1PZKFHFWWMyS9E=;
	b=utewJHI5lqjFDorISdhNsY9I3jCD5zvNiON0Va/sgaRGp7lSlVT1aaqFaMvFEvqWZH5eDj
	CcW9aqHdspc/B0LzDi5TvcJbGfDvMrEyWjSrql+ATBgm/a5tWsgOOR0x+3BHVDfVs6QvzL
	2+XqauqK7k+lE0NqsSkOgbNavPvl2Vw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JcvfeDel;
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30BB861133;
	Mon, 14 Dec 2026 06:46:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2491F00936;
	Mon, 14 Dec 2026 06:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230786;
	bh=f1fOn93zoE5jLGubC8y5K8B4fu9vJ1PZKFHFWWMyS9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JcvfeDelay21NSHgYj7NFAofVG/lxwprDzMlPQZg8toCfXSxwda4nRNZi4xVMTtIT
	 fDl2NdzOTDj8cNn9j9WqbMLATL8gZmwQg/Y/IpAq15MX9AzbK9gkLd8UinoN7xsMPU
	 YrSTVAmLhW+1q6VVUJ6GYbFAs5HtKFQokVlwbnkhtxb4+NEJx5aFyNA7wt88mctyGc
	 Baylk577lRAfHSegTwV16LU5pecLvV81sqDBS/8DJY2NgRguSn20Ebeun2eu5qCaja
	 rscxqszm25nW6NI38/gpicI9AbkAsLqaaX2gKSxOpozvuJXxXhjWxzMhTZj6GNOyx8
	 /W3rK4MYy+/RA==
Date: Mon, 14 Dec 2026 08:46:20 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, ahuang12@lenovo.com
Subject: Re: [PATCH 1/1] mm/early_ioremap: remove unnecessary KERN_WARNING
Message-ID: <ax-QvJsRH78OFJ24@kernel.org>
References: <20261214021320.315-1-adrianhuang0701@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214021320.315-1-adrianhuang0701@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 060D6180008
X-Rspam-User:
X-Stat-Signature: driwztcn4uq8snicejuk8upgp8woa4kf
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797230787-903271
X-HE-Meta: U2FsdGVkX180WJi79UM7B7+jQq9OpZottpCQAaToK2VPn7odOt5C6KVKGlbD2Anp6glHxBvrSZAfB41XMMhIoSJ/L309YUljd4ote5+zBL55Dblc2JSn9E+ik75Ku7qTmVqisMDRlqiHubymus8m9YfW1dRVUDA99BGQ/eAv+7gVui6rUUV2PbOwv3j5AzWVCXSZX9agCjdXkCi3ki4qpVq2FA2f+QDt+f0OOnREt/Nlf/yg5iNTBFFV8jyYdygvSk02RlhKJt9K+R1YgV6VCAw7jSyLwi5PM4oSah8YoH4TnaDLOzvq+HjZ+o/wRbUhCWxUnMv6wsplCTw8emO4fHrw3zXFZ1vXhpemD7kSf0kR0U/I6edNVoG5IuC9VAcTOJm7KQ/HkHmUOSQwE/JcumttNlH5oFmkNGdX8W+p7+MIXwG8DPQBPhYQNxK3mR26IWmXwQZ5p5q4sLDMZxLJpr6oYaiJelUM/H4wGx2cPx1+Hn/xzP+ReMtc91uM2UkGRpXesdpiDw96m0pNMtvj8Q1NnhXU9gQKPIo7bt+dRGboV+lkDfZtb+7uqTNK3nPEoT7H3CtyNJk672H2dC8qd9Hfwpy+S2dwhzg8wUok0Bqg7D5NwOBpqC/PLwOqGlPZl4qQBN0wwX6js39oIdRE+rRjCzCtw32d9pMFurirbJBhH80/aSnUHN4WGAQt0qPwHkQQ0qnJHwTP2oM0lRS2P66bpsJqqwiIDH4tOU/BtxbvRyzhvW+gKdOOj1/xUPEQHXa3tarGzbqHb4voA82eAbiIwNd9QNE3G8fZt/T5c59iMtXO/TYu76YqQXZ75xcbYod1mjZ8IMQx09IX6nThD0mMLLNvLCfpbRH1RGYvVxCBYRE4B2wGJuc+e/5SwbB2PgKdF60yIq48cBICh9sHXSNGkXOX8m/4/xBn+Tq3p9rMBl+v2MB39o7rNJ7WCXAb419AenMMEGZhIRdHm19
 3Zdg/0DN
 SfDBf2rpwYGCKI6cc9DdUROYUbWgmlybhojlzeHoSkStZDyfT26Uj58Iuou3SZTErXTSTA5WAc6MWY/MnVuEu1QC27y2VW5d1rq889FA2A2GJZW1ubwiKxddZVlq8g7V4BI2kqFbjX78rZVHTNHte+eJcqgnfUu9KCyygVm1qs62ukwdSL8VT4mt2lGFs2KjgfS2tiz8H+fJFh6QRh2TTdGa9KnoCKJDeGe0SFxqnDormsnz/OTjvJGLM3r7YGIJs/faTsuKTTye0mWvB2Vg+mpLu424zi+Zw50Vm8Sfst0aFLNTIOBdZ2DpFB9KEy0RI4bRAxG7qa69+JH488Ia2AJbzBxKwNXTKD8UdW5KqyniwVECyHupSlyUk7noGZZk4K5hv5QC6zi+4/MjxAzeAUIScVuqaOZW7U5g3zL1Udm7JYK4NUbawGhP7gX7rXdPQFTDk7CAtNYyvSW5/S+JmfX1QpDa5qrDDCeLndjYf8WJRogc418A1P+XiuJIHqzBgnP4V8hHdJf73lupvC+q2/KAvI9AHEQLnbd4AUzyZm8sqbEzRHpg5NPAaSTtd9QAxD7Ur
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:13:20AM +0800, Adrian Huang (Lenovo) wrote:
> WARN() already handles the warning log level, so explicitly
> specifying KERN_WARNING is unnecessary.
> 
> Remove the redundant KERN_WARNING argument.
> 
> Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  mm/early_ioremap.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
> index 6215b90dfef3..70d63b7a0c18 100644
> --- a/mm/early_ioremap.c
> +++ b/mm/early_ioremap.c
> @@ -99,7 +99,7 @@ static int __init check_early_ioremap_leak(void)
>  		if (prev_map[i])
>  			count++;
>  
> -	if (WARN(count, KERN_WARNING
> +	if (WARN(count,
>  		 "Debug warning: early ioremap leak of %d areas detected.\n"
>  		 "please boot with early_ioremap_debug and report the dmesg.\n",
>  		 count))
> -- 
> 2.43.0
> 

-- 
Sincerely yours,
Mike.

