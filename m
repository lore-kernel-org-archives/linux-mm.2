Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84870606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IopLFxyB
Received: by kanga.kvack.org (Postfix)
	id 8783F6B05B3; Sun, 29 Nov 2026 14:50:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 802446B05B4; Sun, 29 Nov 2026 14:50:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F0296B05B5; Sun, 29 Nov 2026 14:50:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4463C6B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:50:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C4295408B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:50:18 +0000 (UTC)
X-FDA: 85489198116.07.517E58D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 201554000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:50:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IopLFxyB;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795981817;
	b=vkYyLSQFaQCVHwke+++4kZKFMF/+ryOfYvlWWtxgnxjnypVxPu9+FhBen71HisiwvaOGtG
	wYMipm2z4LfcKUH3hdd1XhK6btFeeXraO6aBtySYbBtKxvFVlMJ9OXISh5Q4yjte3PTFpH
	6C9jylKicBjC5o5OznGkwYXKg82VpJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795981817;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hEaYUjva22uY88tUdEsSoXel3bQogrGzsAzmZuq68lI=;
	b=8mChNnBoeCXjyLtA8ATCwuI+DYzSs117vBR3SASJQZzX/CxsEri6BpfMkK+CyfK/2KVCqx
	GoJtfFiYEkTcArW1M2+defkvqIOKADZsAU77rHvRkPShiWz1gjJVlzg9kWhmsA75UzgMml
	mOncLTdjNY4s1rgqM73XT7xDX4S7o3A=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IopLFxyB;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BACE46120B;
	Sun, 29 Nov 2026 19:50:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8435F1F00896;
	Sun, 29 Nov 2026 19:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981816;
	bh=hEaYUjva22uY88tUdEsSoXel3bQogrGzsAzmZuq68lI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IopLFxyBRY1D4XyQG/MWX9mShEzirV7W3fHWxlbwOw31IwT11K0WvY2nenqT+jBQt
	 0038tEo6NoAkTphWF1Her4Hodi+TdUtLWP/0kg0C08BXeFJfRgY+a94v8L2QwoUIzV
	 67sgB+XZYrYZZ/cF6kaI6ZWR4Hglcno5/WF9iojv8Ye/Sf2LHa+3PzAWX13mDseBpS
	 KONy+8VZfsvzJEMklKjDAm5FfaFrjQ+jVqy6iG7Ra7avHaGtA0D62Y5n2YYIiQtO0M
	 0ntaf/oeqE7JGdTncZiboFivYzIL3aeDlKSHkQH7N6kwyJVn20PESHfLQMZUt8Yqe1
	 Y+JdwcwauWFOQ==
Date: Sun, 29 Nov 2026 21:50:10 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH 2/2] kho: count bootmem in CmaTotal
Message-ID: <awyB8ggE70UIl_1F@kernel.org>
References: <cover.1795928397.git.chris@chrisdown.name>
 <87b6c744e6413d49872df0ccbc8798c409df51b6.1795928397.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87b6c744e6413d49872df0ccbc8798c409df51b6.1795928397.git.chris@chrisdown.name>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 201554000C
X-Rspam-User:
X-Stat-Signature: 9bpp3cpk1af19fry1d8ptemx9sg4rrp1
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1795981817-722982
X-HE-Meta: U2FsdGVkX18mfjiiwUryY+TgcesMWTxNsDmsLt7AU1P/11dyzDc9Y7XftBRzu9AF5gjNtTXBexUmGGyDJ9AAV8ibJtTYtBkzjncGYRiSjzMDjGigcFCUOQtuW3tRCelHmXehOGEfZpiPwn7UJBHuwjnPM3qzAB26i9Vh/KBc2Ibsdn7CmgmC2F3IHONSWyPWZ46dJd/yw/8Jd+mURL6nVNDFdkRUwilvo0/g87jEUQkmc03XTHBQi3aFywAQuvSTcRjdU2hJpqa1Kd0TDFBMjcM/wp6J4wmiPXd5BQF/Q+BhYwP8gN1b7eijNs85AQHnfAwSYDLDXRZg8uHrLTHHJNjYa7he6cStMHkh7PxAF+1l1ojXrKfPrPxtnWTIwXmx/Te4u5ul/rdTPnPHQBIBBCWb2ofkCujJZctJvkmauu5D2bd2wW/oQK1ls+V6KVBnOrfUqntSoUZcE7tL2iX4Jw70qQ8gILnFbGQcc+iAUsAJZ7yz9iKw4eYUkbYuHF/pSp2c7oCc7Nc5oR8ntLgxSl6EClJ6/od1Wqd2/+FS3LXC8Ft8LrOkSCt7M164drQacrK6KeZZS7PA81byGhwca8WsyJSl3fOyahhE4nqMrxTyeB7KuquMmdb0IoMNOZvwcl6Muv7PLHylJebWQ9yO2AAevdl2Pp91TKQ9syFAD8NKOHIdS6cUfcq+405W/54IdP0Huogq8gyUYbGwpHfZgNpxqszXyWQuHZNi+r3MlHzm0dN/sHd3IyXev1Fv1cPNcQSXEUfyvdMYEEd3Qo2/YhYxieZySzOwI9nOLYiJ1CtKEp8+H1C9ynvRWb7p4b6b/kYl2bpdlEHFi8f7jj8S8c+N1Fa8Xh73waBeMrQWE1Z7nKCcOJ0Vb0JLUhmH+1PfJVSnHfGUKLjRdjj+2hx7qn3aiIl1rtNe/KqkJiaOKzjXCrxWTskzywoHh9dNYPnqox9GYZT16bnii2McJqu
 RD0Nz/3B
 tDdpJT6RuLo9Yi9Z1/HHNX0BM023h038k81vXsaFlMVZAKMDhGgD/A0sSiHh2NYTjLr2JpAgb94/MBRKCqMJ4pEeZzapw4T8zQAqwc4Spq6GyaQHvucTgtftfNXJDpZgQDnolI8+x4EIos/j7nqXADddKoMSIHt6Si5GEkT3CBnibyTUQUbfN8TmgxTMBIyL2uHDbTS7wuLX7un7D5QPm07yfNqs3D8tcVn8vhUO+YTYOdMFIB9tK5Y+Ax3SNUaZqovH364ba5D8emeOcpHI1eeS+tVeXCGYOtbX8YvNpXTElDj9XmfT5isFYSUkXSJ0hEWw5X8wBjgLA4XkIXd7tqW9CgnfJRg0mGPvwSNZEZjZrcb9PP9Ohe8cG7QvW5BBKr93+Qqig86SpFVsme7DQL0D+zYZsYV5nVAtaoTA9vmxwTHFd3EqlU76efs015W/D7R2/IFxpItIVETQzvX/EyMkfrgU8TeIS9zc2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Sat, Nov 28, 2026 at 09:01:51PM -0800, Chris Down wrote:
> /proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
> cma_drop_area() and cma_activate_area() only update it for their own
> areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
> MIGRATE_CMA though, so their free pages are in CmaFree, and without any
> other CMA areas CmaFree ends up larger than CmaTotal. For example, with
> 4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
> bootmem:
> 
>                  cold boot   after KHO kexec
>     CmaTotal          0 kB              0 kB
>     CmaFree     1071076 kB         988188 kB

Can you please add a table with counts after the change?
 
> Let's add bootmem to totalcma_pages wherever kho_init() adds it to
> zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
> boot, and in kho_account_incoming_bootmem() on a KHO boot. With this
> applied, CmaTotal has bootmem accounted correctly after both boots.
> This happens long after mem_init_print_info(), so the "Memory:" boot
> line doesn't change.
> 
> Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kexec_handover.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
> index 7cc87338df24..8efef4a37991 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c
> @@ -1886,6 +1886,7 @@ static void __init kho_account_incoming_bootmem(void)
>  				continue;
>  
>  			page_zone(page)->cma_pages += pageblock_nr_pages;
> +			totalcma_pages += pageblock_nr_pages;
>  		}
>  	}
>  }
> @@ -1950,6 +1951,7 @@ static __init int kho_init(void)
>  		for (pfn = base_pfn; pfn < base_pfn + count;
>  		     pfn += pageblock_nr_pages)
>  			init_cma_reserved_pageblock(pfn_to_page(pfn));
> +		totalcma_pages += count;
>  	}
>  
>  	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

