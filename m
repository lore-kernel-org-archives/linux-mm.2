Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E20B606A320
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd81KyQo
Received: by kanga.kvack.org (Postfix)
	id 7F0C66B05B2; Thu, 24 Dec 2026 06:46:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A1026B05B3; Thu, 24 Dec 2026 06:46:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DDF16B05B4; Thu, 24 Dec 2026 06:46:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F5A86B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:46:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C4DACA8C18
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:21 +0000 (UTC)
X-FDA: 85578698562.09.449F208
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 26D161C0004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:19 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zd81KyQo;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798112780;
	b=xGBSqLrO/EtGLic7sxOZaywu2zFNpFt/8G4gpieVQQxuPTazpmTR2ZysptI16Tr6f/WXYH
	yKfOqBZDIokuiUrpHV5hIs2uxKIFJV48nlE3mkenjkGYgfOmKKIrUrUex+WGhCtNkUx9js
	BRXcvyMW6sIuIbcEiRBAEPwQyHpQJ1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798112780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w5dnOwhVVi6fSAQSEzuNEXn2QHI2gxrIW54gsSx886I=;
	b=8MZwpZ/8/cO8NHXAM2fUbJ8+ZMsnfutN/9Xi8XYNLq7gEILDemwjPDkh8mTZRAQPe4yCC9
	2PVL1ykR5dtGdk8GvV3NuqrxPUbbHSDc/ghHh41Tm4dE9iitNFQh50fEqpi0yiw42Iapa3
	+XBBfGTfh5w+MZUg0Y9IZudqItGyUd8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zd81KyQo;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E67A4183F;
	Thu, 24 Dec 2026 11:46:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E5B1F000DB;
	Thu, 24 Dec 2026 11:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112779;
	bh=w5dnOwhVVi6fSAQSEzuNEXn2QHI2gxrIW54gsSx886I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Zd81KyQoHp+/2mAV3T0lvIaF56uMYDl5pe9z+rr9n8l78ixQZCJv9SG1iNNARswbp
	 jyfbxQaq5wia/gdFxMoHjmSVohJGirdVua4ZKBv8pYeR/kfegn6dR7XehWfC6c00f0
	 w/Aqgziyr/BeF2nPBXZ98FqXYa13lNwu6HJaxLySM+pIgrXuuUe9zkZaQ/kZ466Em6
	 2p19wYCTsY4Bm+WlTbczn5gBpqpGNXaqymZR2XkVqAAgvaJuCB8YiTP9y9rkW71Yzn
	 P9AfTOMi28JzdBfbwXmuEnsC4Tx8KLuKaaeC1FPinTkhumjRWALyAAGfauJGj4Cb18
	 bWdU3NKcavlsw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 06/18] liveupdate: Don't WARN if tracking a
 retrieved file fails
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-7-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-7-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.7765342552140987311.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 26D161C0004
X-Rspam-User:
X-Stat-Signature: xuk5j5u8wrktxirin6e6rbgwzq5gg15k
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798112779-388006
X-HE-Meta: U2FsdGVkX1/EjjuQsOiQjWWwkg3zV8PNu+jETGj7Pe0KrPKIBxxxBvwfoOf/FFXxDcOEs955fyZ+Qk5mgdetOiAr4J2HNZuCI1lRcI9kXv8LjG+u9HxRStJsp710R2HrCkzcVIECHlPTzEjre2tUqeg1UxUC2LupSY78e8PEtg3KAzfYoku79jksHJBXLcThf+kjCffMEctKDJnoSjfxft7O6PuLGxao+JbIDG/5Rf66kpfCvfgken1nGcXvwjW/tR7GwoMOYzjRtm59+dzbwx3pB5xiw04waKVDHZWs1Qcc7crqxjJbUiFj78BDae/jT/ng4/MH0KRN3RW3Rae+RyRRipYYtQKQwnlXnmy9/JrvMf63/1QlWM8YunbY2L0YN751xYnwZIaT4gSLl0uBXhCRVWF/GZsmOdQF5kNDB5J+Yqnc9JJ+gvAyJeAm4VUaGFEeAjM+jk6crnqZmEqJFT/LurHpkfeTDB3hoYmwDHEuEdZjMEy3mAuLWP+9LOR5G3iA1gWO6U5XPKA5WFZ7/QL6AyP/z2Iuo+kxsu6uTVaMjjs3l4Xw8rvQtIxXlteRfn147+mJgsiV7ryExOItUC88weOHLZrxT3Y82oPN6IP6kqk2fPZVBm72eqO8GSAXuOa9JDISfVLf085P0FrCFBULC11skUKKHTT7ymESOhhq20OpVO0nWXUioEUge7XjUMa/cKeNjLubM1vEjmFQY7Fmsopb3t6JfkadE42Sk+XO+MGfpPey57AlkfYvrCWyf3ioiOSU2g3fH+h7f97FQ7yoDKm/Sa4m+08c4r7PblWhQFwwmXlDqMoKDP14vcdv2AEumCS+2TFLNzRKre+YR1TMExQv3Q24pbBh4iqxOre/TlRWpMuBcaBtkAPPnmVLp0eztZS7Kh8PuwW+gjHgnf0I5aP+EoQUHwnnMfOyE4P+NPbnkgsJUIO5DHpkPJKmR0sTZsmxf/54DTtfFsV
 R+B7/ZTj
 B/uN6dqPBDsBFPTvmcX1rhkZIhyZFcrsZZhG0thjxhRhJCHAihMDf7daEXKag39mMFIBMN4fgkRqBlg/9yd+F6Etm2wEfL96ODDvHICsZAH9rtJ/Yn8giNpbj2mBRpWulTtentr7urwvehfxW3ckW5Yffe7Cp47tZju4Bu+Cu5TXrqfIzphcA8gPQqG4sX7OeQ9F9bHRm7V0uxvLwDZbUsFB/XEOjDPZvcHyHPRQX6dTJeIWkrCEinRLpZoplU6R2AESITlWxxqxj95fHNhC/lIWZ6MU0h31hZY+6GurwetlyhjC9cGamaVdxKUU1+VnJdFsDAixxDL2RfxNrNBpzuoUjGzgfMBm4vW/KCWTc7nnJCtDxhCxTr9xKamxhSLccN4b32SvXXJ+J47EUmicxrYXEDY3gOmCouBS67/QbZW5kMTjCj0jX/HJGuD7tPRkFt+RI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Handle a failure to add a retrieved file to luo_preserved_files instead
> of triggering a WARN_ON(). Make the failure permanent, and keep the file
> until the file set is finished, like any other retrieved file. Only warn
> if the file is already tracked (-EBUSY), which would be a kernel bug,
> since a retrieved file is always a new file.
> 
> xa_insert() can fail with -ENOMEM, and userspace can trigger that with
> LIVEUPDATE_SESSION_RETRIEVE_FD, so warning about it lets userspace crash
> systems with panic_on_warn.
> 
> The handler has already consumed the preserved state when this happens,
> so the retrieve can't be retried. Keeping the file ensures that its
> resources are not released before the file set is finished. When
> finishing the file set, only erase successfully retrieved files from
> luo_preserved_files, so that the id of a file that was never added
> doesn't erase the entry of another file.
> 
> Fixes: 00d0b372374f ("liveupdate: prevent double management of files")

I think it makes sense to merge it earlier as a fix. What do you say?

-- 
Sincerely yours,
Mike.


