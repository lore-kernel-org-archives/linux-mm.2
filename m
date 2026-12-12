Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10129606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ7Hw8pd
Received: by kanga.kvack.org (Postfix)
	id 0D4726B05B4; Sat, 12 Dec 2026 02:21:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0ABAC6B05B5; Sat, 12 Dec 2026 02:21:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8F726B05B6; Sat, 12 Dec 2026 02:21:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BDF296B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:21:40 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C9E6F1A04A5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:38 +0000 (UTC)
X-FDA: 85534485876.28.CF2825B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 271CA1C0003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iZ7Hw8pd;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797060097;
	b=coNqgjV0CGPcVmHazZLpuZarbR2vyYSUzRTJ+Jfm968ChS4Yh2yuAKrVAW9io+kKdmlt+H
	3O88FBykro1hsvFNpZ4AtdIOoCv/Q/a6wiZuZneuf+VOKUc4x0JDdV4K65ZtM4cuQcMdXQ
	Xy2tyiT2NWxbcP+A5JXhaK30B5VkwHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797060097;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rmBuMfGDdZ35cyYEXCvvXfdEnx6XGi2ibSQt60mv0jM=;
	b=aSkZ+WPmwv/eiNqGAO+9sQa3YVzqjgstEkzM9ZpymaXkTpKmypXYUYhotAi6Cbs552aEcU
	+A79Th0HN5tyIlyJm+KOo4F3if8ERu4UAHslypcw4nRGyf25jNJHjng4uYd7ek1qtWowZx
	huOin9e49K8IkLQOWJpGdCo4m13i1uA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iZ7Hw8pd;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C149260A4E;
	Sat, 12 Dec 2026 07:21:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973D11F00936;
	Sat, 12 Dec 2026 07:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797060096;
	bh=rmBuMfGDdZ35cyYEXCvvXfdEnx6XGi2ibSQt60mv0jM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iZ7Hw8pdrc8KSetA/HL/uRm82RwHMz0M+8hPvwG3iVmbjzUdrPsJRUMA9KakStKNB
	 lPrwEIqIcA0n1KWtj8SGXQhw7oWuV5EudoihXFupefc+wbgfGIUOZMNaSOWSFxyGVb
	 oTYliM9ZHo4sCkgvtCXrpfTlhOTm3FnKAohMgRNGCuobZbLUEIYu+t240s1mT2hO4K
	 R3qF/g6wXxkQxuk1rBDhHur6ldKYZvnFMTIZ2MtmQV6F54sk/V8kAU1tWmwl6eHRRE
	 enqvYJ2DChoeI5IfVmHcttpJiF/GMQZ155gzlk+umAis3XHrLQNJKBLF6OtJOKyzzR
	 f8UmxJKHdECEA==
Message-ID: <sashiko-outbox-265159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/4] zram: batch statistics updates when freeing
 slots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfeng Chen" <chenhongfeng0212@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Barry
 Song" <baohua@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Jens
 Axboe" <axboe@kernel.dk>, "Johannes Weiner" <hannes@cmpxchg.org>, "Minchan
 Kim" <minchan@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Yosry Ahmed" <yosry@kernel.org>, "Wenchao
 Hao" <haowenchao@xiaomi.com>, "Wenchao Hao" <haowenchao22@gmail.com>
Cc: "Hongfeng Chen" <hongfengchen@xiaomi.com>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Youngjun Park" <youngjun.park@lge.com>, linux-mm@kvack.org, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>
In-Reply-To: <20261211072047.1868714-4-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-4-chenhongfeng0212@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:21:35 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 271CA1C0003
X-Rspam-User:
X-Stat-Signature: p45z7gnzuxqe4usbh4aumci4ttnwrex9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797060097-345677
X-HE-Meta: U2FsdGVkX19lNMGcnW1aJfvaWQ0x+HBtMF45f7Af1D7H9zc7fnC+A4bNHFLq0ajiI4Svzpuvj7S78dxLfbmLDu/wvSzPbJ/THG3hzql11iDY8M6WL8a5t8sbmELPELZfua5VkcDihjef1f9WIjYHyUMb3zwJ8XQGCXJr0nIBHU8Pk6OZuPTFp3mkQ3LuaBU1SDMKhPxk8pUcE+hcQzZa/QQQBC1PA5OwJdgo/6O5CxSHJDX+H8QvZJ1mcf7TfNJc4KDHOlpG3JD2yuO5SPDVldwcenfWx/zqBAetGz+3OhrpWVYMO7ToXuNdwphMcPUnbe8yu9iMcIn2OfMEJCdJWI8Ee2i4yypTAoNPVndYmLReaLhkDRSM/P1w1uGHuiwLIQWVLxkGFSG6p4v6mdpq7CenO3W7IQTir9BRSF0aIVa42vdQEemGBtD6FsJ6tyzAfiGHpeXjJNGNjw/N5M7Vw/13lHJuWkB43W66QRJ9BktkuI2LNVuAs2LMt8bQCQFbLM/1ZVBHCroTo7Ktrqebg/P9oml94Q9lDE/Mh5g5MLBi5tQi6snkb76IW5X5q5IIOtCXZ0C+Iu4M4Rfh3pEIRlTy3H+biS+I2DIHWsJY6xCfJayn2qCI19Yui24hh1mgZWDOWQ9/CqYyybdv5dwWXJLwaHMeYPe4vAAVpYwGwAthcoOxSCDUf+w7EyiyT2ig10mJxQOGlDCPypJb24rHi/MKH8zNEs/Fw3ostVw+4k4kP4SQo5ot3FQLhBK45ftUWlDvYLgt5oHgmliNXYtCPqWVV+RKn5vSH8bpj9oRnoaZVYyK5W1606NcatjfEkHpQYUqIh1bu3sQRIUfU/1NU4AH/fHU5m4tTPPl3LbVNVnO4KNVbKpWM9dq0ihfIh5hrIq1r0+qhaRgkyonl6Kzc5baW9raPp87lpYOUWVrysfSq9qeUbPl+XhfT27MlSJ5cibuvupCQRa5aVhifAb
 PyxRhcUv
 bx3VE2Xj6daTZJf0KNzjWMMHiSVLjGuVYvk+JU2ovIldLkXdUspMStXboPyOqTDFrdVe8RT56aczQILUVjiE/hhgrKzloM/iZaGkHgqgp9F87ndj7Ms3unix7DM2vA4eBaZ8GKQpSfXivq/VzIOJ9S+iXSNiPkJs4NaamMOjgjfhqSyB+1iExPBngBdkdByoySNAYOjoSM2pcXPtAancQ2tloMyW0aIuyqnfbC04mW+UQl+4DTvgaIdHRv5QRML3LTFVN/8gZPVdCCvRca/18CqRThAmmetVLjf8b9+m7eg6TlPh8iP5KFwc4JSaafXuBbXzauxAZOEdo6H1uP5GXUAwlyOntPCOQ5G7JN3utIzMirqsYHLMSy+3dtaMAEq+c8LDi4JfPq36I1Mk12Cw5dICZh0P+St83NCfv6X2izSFr5KatRJ7di4Pr9RLECHnl8vrK2LxKO0e4GaYUelPqcoiwvRkffv0PNne7glpMlY9I9hf5CJulDnfkZznn8qT/aktkFOuOaoI4nlI2hfCq0FLFrdVKR4SPGX5vKDT47FOHy6Y+QwKfgADxUDiNblLxSrEmYSNz77fBjKKEo2CR/wSm92Dpn/+/jV+f2XXWvmG7m38OQNMUBhCwoYpE/f2iSu7Oo5YZSOf35+sPLOT9sU76jpPr/RbNnVJLJRDMD5/N6gmugEBuoZw/cE5Z4iKl3RNJcTi4BrJt4RDYunBti7TtIB2gHc5jH/z7Y2jitV2ebPKG+3TSQjQQJWe7GUeWu0KfVwsiG7UmwIX1fM+mF6297XF9Ok/ddf46
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] zram: unlock slot before deferred zs_free_batch() in
  zram_slot_free_range()
--

commit c3e441ee88f0ece5cd0c2b945cef9a1bbd53b909
Author: Hongfeng Chen <hongfengchen@xiaomi.com>

zram: batch statistics updates when freeing slots

This commit updates __slot_free() to accumulate statistics updates in a
struct slot_free_acct and defers committing them to
slot_free_acct_commit() after freeing a slot or range of slots.

> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> index 3413ed45fcc46..184eae3486d20 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c

[ ... ]

> @@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct zr=
am *zram,
>  					  unsigned long offset, unsigned int nr)
>  {
>  	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> +	struct slot_free_acct acct =3D {};
>  	unsigned int i, n =3D 0;
> =20
>  	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> @@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct zr=
am *zram,
>  			continue;
>  		}
> =20
> -		handle =3D __slot_free(zram, index);
> +		handle =3D __slot_free(zram, index, &acct);
>  		slot_unlock(zram, index);
>  		if (!handle)
>  			continue;
> @@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct zr=
am *zram,
>  		zs_free(zram->mem_pool, handles[0]);
>  	else if (n)
>  		zs_free_batch(zram->mem_pool, handles, n);
> +	slot_free_acct_commit(zram, &acct);
>  }

[Severity: High]
Can unlocking the slot before zs_free_batch() race on
zram->table[index].handle with concurrent I/O?

__slot_free() clears the slot's flags and size, but leaves
zram->table[index].handle allocated until zs_free_batch() runs.  Calling
slot_unlock() before zs_free_batch() exposes that half-freed slot to
concurrent zram_submit_bio() callers, such as a non-exclusive O_RDONLY
open of /dev/zramN (which swapon's O_EXCL open does not block):

CPU0                                  CPU1
zram_slot_free_range()
  slot_trylock(zram, index)
  __slot_free(zram, index, &acct)
    clear_slot_attr()
  slot_unlock(zram, index)
                                      zram_bio_read()
                                        slot_lock(zram, index)
                                        read_from_zspool()
                                          zs_obj_read_sg_begin(handle)
  zs_free_batch(..., handles, n)
    __zs_free_one(pool, handle)
      record_obj(handle, 0)
                                          zs_obj_read_sg_end(handle)
                                            handle_to_obj(handle) =3D=3D 0
                                            get_zspage()  <-- crash

In this window, read_from_zspool() sees the flags cleared while
zs_handle_is_allocated() is still true, and enters read_compressed_page().
When __zs_free_one() zeroes the handle, zs_obj_read_sg_end() decodes
obj =3D=3D 0, crashing in get_zspage() and leaking the zspage read lock.

A concurrent write or discard taking slot_lock() in the same window frees
the handle and double-decrements ZRAM_STAT_PAGES_STORED.  Deferred
zs_free_batch() then crashes on the zeroed handle, frees a newly written
handle (use-after-free), or decodes a same-page element as a handle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072047.1868=
714-1-chenhongfeng0212@gmail.com?part=3D3

