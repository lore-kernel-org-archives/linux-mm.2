Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FC3D606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAvgpVM5
Received: by kanga.kvack.org (Postfix)
	id D05446B05B4; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8C286B05B6; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA15B6B05B7; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C3856B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 787A514159F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:36:00 +0000 (UTC)
X-FDA: 85569298080.13.EF6ACEE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9E70B4000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:58 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gAvgpVM5;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888958;
	b=HSfIP5da0i5kOEsFcPjuPoSWsxmyZUQ7Ct6kUGOvOSHPbbtJXGYY+D2Y/NnueB4bcXVptF
	lThjDBIx0mjT0fVg15KaE+q06PdH3ODTb/qh5h1a+lka2YFqhIE2VE2C3I/cAsmTHymUct
	FdB52Y6jHRi3QagEr6U6c56bHMuY6RU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ANV5525p4+yyVecuNeq+X+ceMI90h1gwbSgJrLiD6OM=;
	b=xeaHUxvYZmCO2clBQu98VN8RB/8MaTm4wiPh19Z7Pebn5ke6W0BDiQ5CTg59RItxrG1NRd
	iGQ1rg8GrsZX1+/VM+fy8dYeX0MYa9fTmhlHvLe/KmWBeZL8hs9g3sGKjhiyxndIGEpkqB
	rHKQhOdkXZxhstuXSVXVUeCi/fmHIDs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gAvgpVM5;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA7534510D;
	Mon, 21 Dec 2026 21:35:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5541F008B3;
	Mon, 21 Dec 2026 21:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888957;
	bh=ANV5525p4+yyVecuNeq+X+ceMI90h1gwbSgJrLiD6OM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gAvgpVM59x08WquML73d5cHr/9hoRECoXL9m91O7LgykAyuaxs0nifzEoEysMwTRa
	 vvryWaJjL2Y4NRktuzdQxuCAivcuynXbI1Ab34+jsuFY8yjK+1wlaQcuIai54+dtOP
	 lURj0CI52UlKv1DaZ2yWoCGRlwHnRA97QXAjFzJvLbv3SM0IvfRtLTjE/BkZo+WzhG
	 5cj2N2Tt4MFNAb3Wd62Ae3xZXB+3JXpxQ6lnnedD34FJKEtgOjoyDhPOa/K71Upynn
	 DB24FSkFc6RxwGkcOZFB9zjZ8kliUGkXTCvPtx1C+3J4NjdTBGUfOoVz0krjG6+UiW
	 msheQqV2wFmeg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is
 preserved and restored
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894484.2551658.12098689162788791039.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4562; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=1SRX/68BT/hWyZJBCnLUqjNJOe7IumtbLq/0vrCHL20=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu0pRjeUoNu5A694n6MsJdVRgijrArPgf6eI
 utzyA4sL6yJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtAAKCRC7dyhM23N6
 3hbgEACVBuroDhtqo4ohTiZExRPy9P0/XqEf7OTNdaFIgzWhaWDCRLQn2YwfQe7z9ZJNGWve5gw
 gXqzouK6HnxXb0SfEt4xHiPcpEzDdxQpuSyeFALt0hykrVPuepYrQEmWQ6GVk7gUIhSvW0EJ8Ka
 H3O3rzUGIpF6/Mg91oAkZPmrhggMtccrXv3oWF2gCIcs/dC9RfkzNsFAACwHjl7BZ+TI5fYVfoI
 9JTMk2EJniIvj9vxOtGaG3+rKrFF1DthXBm5xzhIibi7Os1ptRKwcj8yWxIzGEsR2PUVPo+MHlI
 usJvJANjawGjGmmL5tbfMrihmShhQco0MIvSDvPTKdeNh/lfg8nOFRqDrZo/nAeNU4j9G7MGPu7
 58QhDN+UCsOxGq/qc5rcEZZh3+mpCaHnetlkQfuPej4m59Cp826Lz9ISPGQRskmkae5JxV4UzfR
 7XRe71DCRfYKZTUs8P8+ENe1mvH6s3r17pGCYS6SlTBu/ebbAmwC6bObyed/EXNMJqhdjAoMc01
 7btN7UR9VLUGF0gbkhEMkL2iJ85r751HX/Ae7ELq3pFlfnaW/IWgN72yGrpJ3t1EPt9ccuRoOnG
 aiDwXkz05EvrOkwYUPCDAfb8JgzVWOtQFalcWg1YRir1+NtRag8GKY4pDF3dkQSzr5Y8XxvmlEf
 Kpsk3YWpUhfW2dw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: f95xf55usn1xcbj9kanxxfwyphygdzmz
X-Rspam-User:
X-Rspamd-Queue-Id: 9E70B4000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888958-382632
X-HE-Meta: U2FsdGVkX1+fCg1Uv29zMjeudBqa7SMy/lzn1lqMMN6hN5q8qnt/EQ8KebCoWA/I+AsBBZR/jVYGYsphRqYnoJIwVL+upd3qjCiRwq//uzijG7/ZyWkKLWTk375Fh0hV4p1pHGpSLFGKXsBl2Gg2q/bRHVv1ngd+cjpaA9HJJFOeh1to6F0k4dKCzQdCZK73q0hwL82MxwY6m85RJIKVDA6S9WazBetTzoxgqp6Fj/jL81yq3b4aHnmBoNEBa7qxcM6prOestuxoy0kvbEGcEJ9889ZwQQKYghzEeRmhX35NlHkoi+IsxQi84XRdF5vW1G6AuTAfn9q7QOeEUZS5Nl6z2p3+dLZ+Zhk2qMM/S31KprseIECBzxLMbWWI4W14aj+K3gciF4OqaR9T/GAzyI1pjZxGN2oOEb8F941s+QyW6w0Yq4ft2doS1AJ/x3deYUkzYzSQ6Mps5wy33NnwkUS/IBjNzdtjQ09sy0b6+0yjOuUcp2e6FtBeFkXZ3TIPa1zmhh57x3HEeM3DZbcIlK0c+sHLp7DNNnCmb6WgSesiGQ5DlKlbixt+MsIMTl4mGi1xpzFUEr0Pfj8jSH1DjrK6isvayWaOsJzgK8O637LDTeXilrj2DFzNuqy7Qwl3id4KEF45Rpc7hF1c+fKtGYU4peRrsvZAnrP7uVjx68l9+tiulH6qja8+rsQgatFAwX1nVse2eBmNOY8PffKUv25sUGDkYn+z59sUvw1YfsEFWMSkMbZo7i71ZPT/ckmeLTOmRmRJaM9ET8+pEP9hOWw06Djlkty6B9jF9dwzth52r0ZBUUI0p6B6hl5zCmRex5xvdkkaAUFm93Jiae6kQk1s8QviDtLjmwIEUW4pfBZlr3Ic/ziPRhSxgT032UMhsGBJ1fj0Iac2S/2jGcX0ohwYBrEd2mHHu3LVBw7fHAUXcAE1V6OncjAKrsYldBy91mGPIX7xAeonqNSOAoJ
 oPELAYXT
 Pq3F3De2c5UsZfymiIGNPztCODEluwNTo24p39HMgjcmLuxN72a6zCvlj4Wt15Xs0AC48hCC1wUWJNyHVhUja3yuZbWRzfG6DRjrlyP5xPU6gQmscYAH1k62BBBM+izb6GQn1/GulbbNdhttUEW1E25LQxb7/E0s3wcn9N1f/i4Q+4mc6I2C9kYD81+LgzKja84zw96kg8FigkvgD1VdVsiL02ApINWUPm0rf8d7/Le7WFiO6XixiweSrqIIIf2baov2kQKgdkFUMiL86cllBZN1Zf+zQFt7IRAns1KPYwIVY44eqrrWmWOhu89zTSFuucPzYphXI7IEBWf6z8h7VsmzrUtUXkc9qAKKZU6IpNFoWtkDzgf6UdFM31f22fBDJooeL3RDTyOPNnOgDPTRU7DD9TlMNUWjJxogNqJCeqTw1XAlaVyomQ7efBDFJLSbnrQgV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> All preserved memory is reserved in kho_preserved_memory_reserve(), and
> everything restored through KHO goes through kho_restore_page(), so KHO
> can count both easily. Add preserved_size and restored_size, in bytes,
> to /sys/kernel/kho/incoming/.
> 
> For example, after a live update preserving a 64 MiB memfd:
> 
>                      preserved_size  restored_size
>     before retrieval       67403776           8192
>     after finish           67403776       67395584
> 
> The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
> reserve_mem regions are also used in place, so only count them in
> preserved_size.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho | 16 ++++++++++++++++
>  Documentation/admin-guide/mm/kho.rst       |  3 +++
>  kernel/liveupdate/kho_core.c               | 16 ++++++++++++++++
>  kernel/liveupdate/kho_internal.h           |  2 ++
>  kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
>  5 files changed, 53 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> index f485c8fd994a..d78f25907efa 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-kho
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -9,3 +9,19 @@ Description:	read only
>  		           the walk of its preserved memory map.
>  		"failed"   The kernel rejected the handover.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/kho/incoming/preserved_size
> +What:		/sys/kernel/kho/incoming/restored_size
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Bytes preserved by the previous kernel and bytes restored
> +		through KHO, respectively. Both are 0 if no handover was
> +		passed. If the handover failed while the preserved memory
> +		map was being walked, preserved_size counts the memory
> +		reserved before the failure, which stays reserved.
> +
> +		Memory that is used in place rather than restored, such
> +		as a reserve_mem region, is counted in preserved_size but
> +		never in restored_size.
> +Users:		system monitoring

I would clarify that restored_size includes memory restored and freed, 
and that both are 0 if the handover failed before reserving memory.

> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 51ecf29599b8..d278d1372ed4 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -100,6 +100,9 @@ sysfs Interfaces
>  ``/sys/kernel/kho/incoming/state``
>      Status of the incoming KHO handover.
>  
> +``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
> +    Bytes preserved by the previous kernel and bytes restored through KHO.
> +
>  See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
>  
>  debugfs Interfaces
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 064ad54c8e91..edcaa108e7d3 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -103,6 +103,8 @@ struct kho_in {
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
>  	enum kho_incoming_state state;
> +	unsigned long preserved_pages;
> +	atomic_long_t restored_pages;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };

Nit: IWYU, please include <linux/atomic.h> in kho_core.c.

> @@ -546,6 +548,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
>  		kho_init_pages(page, nr_pages);
>  
>  	adjust_managed_page_count(page, nr_pages);
> +	atomic_long_add(nr_pages, &kho_in.restored_pages);
>  	return page;
>  }
>  
> @@ -644,6 +647,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
>  	info.magic = KHO_PAGE_MAGIC;
>  	info.order = order;
>  	page->private = info.page_private;
> +	kho_in.preserved_pages += 1UL << order;

Move this right after memblock_reserve() succeeds, since a failure in 
memblock_reserved_mark_noinit() leaves the range reserved in memblock.

-- 
Pasha


