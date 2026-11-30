Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 347E7606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bADwKhDE
Received: by kanga.kvack.org (Postfix)
	id 0D55A6B05B5; Mon, 30 Nov 2026 07:21:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AD136B05B6; Mon, 30 Nov 2026 07:21:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F05276B05B7; Mon, 30 Nov 2026 07:21:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CB1806B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:21:16 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 68D731C43DB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:16 +0000 (UTC)
X-FDA: 85491695352.16.EE6AE3D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id AE58C8000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:14 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bADwKhDE;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041274;
	b=uxSotAzue2FMpqIUJJ9o0pPNIBOijb+8lUXV7ZipgOm+GmgJYjoQY7ioxjelF1A/Rq/CgX
	6K+crPHISrX1lpWMxI7PS5zs9WLxd62nMAAUY9w/QBp+tt5lIslY1eHkGo0Gxz5vD0jAjH
	DtzOkqBz9QH6uzuR+pyJDguWkOhaTdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0EwkAEJsAlZBWLIeXhZPSjTx+gML6H7O8b/WElmM710=;
	b=75s4zRzvy5tgGVYzcZgjGp4uHBFnPt5b/vc3gDGSiZBcAwZjqt2hLMhZEwAaFcFFySJl2G
	8U3Q8JRBejXXNts/RK/ybWkDcLF+yYNnYEY8opRBhryPe2nvG8DelmA4gCc13m3No+7SQ5
	brAzvEuKhXEuRc47+0E4PUwxgcIy9zc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bADwKhDE;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E82061F97;
	Mon, 30 Nov 2026 12:21:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E382D1F008A0;
	Mon, 30 Nov 2026 12:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041273;
	bh=0EwkAEJsAlZBWLIeXhZPSjTx+gML6H7O8b/WElmM710=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bADwKhDElU7D5zmtOUY7uej3gxDrXqiYXgkC8fTHCCuSHoGtUwMmgZN9fu6EytLzy
	 0Vrew9YVhbY53tGPQfOKxVXlgBZMnrh43Zw9KVIQyuXq7vTsZ4o+PN2qHPTPDJMjj4
	 ZT0vFscJSvRIJ7nYsmMhV1Hm+V2dofxGBxb1tubLG0+Y/7QuSaotv96jf3kFaWdREu
	 WbLs2goNEkYS+HGg1sElIJh9a+9Bi9KOrYzQfIW4fe6IwJSCUel5Uaeok6dQGhMEwr
	 4Ci4jTVxI3KYtWJYohuzo0ml9LgjLt89QXOnAlJDP1I58eUfiOY1/IfWieAFwyScs6
	 T1n2o1FRyTELQ==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Yifan Feng <evanfengff@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Greg Thelen <gthelen@google.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127230015.30733-1-evanfengff@gmail.com>
References: <20261127230015.30733-1-evanfengff@gmail.com>
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with
 mpol=default
Message-Id: <179604127062.6633.5931355318618012725.b4-ty@b4>
Date: Mon, 30 Nov 2026 13:21:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: AE58C8000E
X-Stat-Signature: 8jq8douz5owt1wg8ynrq3qnxirexa6sm
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796041274-717699
X-HE-Meta: U2FsdGVkX1/LhhRr/IIWxM1eiU3T65SLpwILaAnIjwhVx/kAZ6FoRbVvj17OSTqPbxnCPZEc7bz5lpDDbATf9Wa4j5X5uOBV9pNZ9bFeN9X8LJ+wqB+Aj2fb5tSDSK35p/R2HDfIHwzWhX0JT53Wklo/Ujr0WBkc2OTaE/pHgohaJdQqOR3lGpXCh07MfQiRoH5ibPThaBJVoj38GrwZVEcbTOhqrnfWTfaHzY4RsNMXRBZ846CnhF8+KNttDmPpQII7hXvJrOEdVRurA+qC/+rcRKz0eWXBondG43ZbLxCcOi2QZWKzlG4MSMSejc/D2D0wR34uHE323FaoNXh308t61nPBnka5uk/DGSY6j+AapTaW+ktytEoLby63q+R836HEr4MdIflhQIqd0Aypz2JYiq8PbyEokjsAoF4TM+/t8hZ4+OFVWoZgJozAU2JyE2H3xLzgYVidjC9F05gagoqnH1HIfwyNkgL7tvc6zTpie2yq8Z1eV4ebOtGkZvk4z8jIuQz/X6oRtL6hWvIKNOSX6JJuhYhOgyGWlybi09bjumH7gMTeydJLBQ0eH1TnU6mRM7P7ZcI6HlQeU6MqZCdMM+aiCS0yusYoOhup4HxVWILln18tbtcZf3r2VflYUyfvpBkP2n6g+MDhgPERmB8f5RR5QypOXeK6tkCM/ONqojhqs2bQEVlCH5AtAtMBjobqm7UUYWmKPB5QMWhBtxkpi9wrc2mn9S53f9iqqryXwkBqeARKfB8YsPURTuBVZCLJSF9NWpDbmrrmjlR3Y+ga4HjBR8Mn4fxMJi8QHfE41/qyrfiv60l8JJVDva8mHupI8lsc1Zyovw+SUg/SSALStrF0z/Dopj3IZ/ML1pkcZxTSIwNnM+giAsJIRj0i6a1r03qWg2cxFGrihPytXvAYAr291dstDd5t7BNLn05HcEpSOuN1uMb3a0202GHMSB2qx6wZ8ano1dfqBFy
 Z6O6YBjR
 oF2bZHLZXl/g+e75hP+fIfduy2Tjp+/sHzTi97Z+dEb4LrFfFprdh5ebVF/iuEbX87wPmzU8RYSHzmLC77pSqGvs7deybez1QEWQ5qsp9WSx12OMAhTuRS+rA+ovWvJ2tsNjonLid5eDvVX5UNwa/IRxuoN2jWqN74014KfuzaWGJjA6cDH2pezfFSDjO4Hqeg35IPUgmkgdIeg8wKvpweNFFikdaLt9ZV5CPTiwzGzdG1OKpbjTitbLDZn0AayAwTV1pquZ55d1tgDo2dF4MpN8CGln0K3Ilx+jthzow/IV6kv/zfyZK3LJ9J+Y6zVhL3W5xKZ66+t0cwpfoWNow4Ya3a3qjtIOWJFm4AvyIv4CHvoptCaax4QdavqD08zIT/RjrWR37ZB+LTDp60UgFMy/pOhxlTtteCB9JmJ4LRT6Ak0JDSavb2e6rRISMCN4bJ7FP0sJ2bi5AZmLltb8Hrh92HQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 15:00:15 -0800, Yifan Feng wrote:
> mpol_parse_str() returns a NULL policy for "default", and
> shmem_reconfigure() takes a NULL ctx->mpol to mean that no mpol option
> was given.  So a remount with mpol=default succeeds but keeps the old
> policy:
> 
>   # mount -t tmpfs -o mpol=bind:1 none /mnt
>   # mount -o remount,mpol=default /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,mpol=bind:1 0 0
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] tmpfs: reset the memory policy on remount with mpol=default
      https://git.kernel.org/mm/core/c/cbd42552

-- 
Cheers,

David


