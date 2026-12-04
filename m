Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4758606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=loVwu8mp
Received: by kanga.kvack.org (Postfix)
	id 007636B05B7; Fri,  4 Dec 2026 03:51:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F20816B05B9; Fri,  4 Dec 2026 03:51:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E36B66B05BA; Fri,  4 Dec 2026 03:51:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 837456B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:51:48 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1DD1E1A0293
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:51:48 +0000 (UTC)
X-FDA: 85505682696.23.FAA29A2
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf22.hostedemail.com (Postfix) with ESMTP id 39FC1C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:51:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=loVwu8mp;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374306;
	b=srsaIb5OgxDiJd5WZ0698JDrHQPNplMcdi62EwtcaDt02+qckn6CjkY1Mrp1Dy5UwKVpyx
	9UL4EFmLmpHDKn4r64vnaILydO2zQB+zusysEUMXrxZ6KPE9yoMHqqu7+3TABY2ch55OfE
	bI+y/M5cTssJDDG5AVu4yws21YhCfh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oRXXvQHZM/lEJEN3FCv7cWrPGY0fCmWZAq/8RAhylAE=;
	b=tf9jEVbngWCyLOWFnd3odeiVCvMrCvIBS7sFesIUFoMeHiFd4fvVVgy8I8VYAnrkNt5+JZ
	3/wg/EakjGMMv0XNopWoc/wAiQrXCJOTDsEjS/QyuT9BBg0mfRHvXTp5xRdeK04Mea4kgC
	n/Gy+Gm4dx1albAANl8/Q3xOn1q7HPE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=loVwu8mp;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796374301; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=oRXXvQHZM/lEJEN3FCv7cWrPGY0fCmWZAq/8RAhylAE=;
	b=loVwu8mpad1ul2UWuKvPUZ+ltW3RqekKFFvDjAtuXe4Qi1ZYeSj0LjxT9iDsztK9D6scrLH0jabKy+cRmItWNiVp7hsBnPUmv8bcrz2VxtcHO9i6VrjOFzsArP7B7IPw3IWw0YxAt3ZhnqR80qB0r3OSRyDSB73V07pPKulF1mo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGGk3Jx_1796374298;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGk3Jx_1796374298 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 16:51:38 +0800
Message-ID: <dab347df-0a71-44b1-b65f-977a7fa38150@linux.alibaba.com>
Date: Fri, 4 Dec 2026 16:51:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] tmpfs: escape the space in the mpol mount option
To: Yifan Feng <evanfengff@gmail.com>, Hugh Dickins <hughd@google.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Gregory Price <gourry@gourry.net>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261202001843.71256-1-evanfengff@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261202001843.71256-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 39FC1C0003
X-Rspam-User:
X-Stat-Signature: opuf65i9am6tt9nx46n6ph337oheh8gx
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796374303-830821
X-HE-Meta: U2FsdGVkX18u7lZCfTAmSVusioTqsgERY6VQyydDoRVRZI5F5i5nmM0I9yxuk6rmwchECDVcCvi7UVKzJg9rIL9i/1Wo2pzbTEhNPZOogX7aJ532dD3NXPQ7E+WddJ/GwAjAWwdKj6SuX5zENRJLAeHrMFEAK2MycD/oAGlm7hjtuHLyF8aRtVUZaeRkVz8c/NdFwvi6g2KQ3lMR0iNs9910DORXFaoHe/mexe1RnCa8nlo6AW0Zc6IkjHFsfjmufLrufnmILOMOBCCXQUy2wZnDmn9j6Ly6Ld+4thMkV8v87ltwvyYDN0xTjmcO2xd2cMZ8KzqsSeMour30YNPfMxPAWDeKyX47GA0TfYD+w2Az5KjJg7uYwYfmfcyjH5ixOsNAvlkig3V1EYKBlZ2vvivT0/UtkjCoHrhLw66s1Ypmv06kpmPGwV/Y1ppASp5tm3PU3q1mWP/VuhyWRcraO7wGlC4mwu4OfpRxBdWOqu21QIN5TnwLeYTfBl1sjJrzPOzNwpCP1RUgzQHF8M0a0ZtOtOb1lzVyO/5ZZ84l+kJUqkk3whz1gkoIykT5OpWyTDXol6AFHaNNLbRuVsfs+eGAzPKWm/cEy66HNRhi6KRziDrYE5g5BiL5Oa+6H3aUMp2oYiuj7yhB9XAElPwvMWY351fMo1Fyx2oNnBO4cVlnY5CdXtxyCdACdB2rpnD+GdnlhosjiDkPejCc3VDM/6SsZVqjnKMZc5sOMjxCp1dlB82I0UL37jmp8opihjQ0Q4AyT6PbJ0DBSTRgAD2tKGNVXkNkpsKeCxrVRYznqqFMknFL4bJ1Jofbp7mlEU2qShSeEd1sfuGxo1mQCkoGX/pGZHgK7fabs70CcWmix3EhS8FDvm8/14COVVGR54URhp/kQaGD77LQbM2wO/l1RAeuiW4vCj3hnAkKH0nMu0ZSEVe8cVKAJNFqkUsjXlcGgkg/tjQ4p3jd3ZNyR/b
 gY4W2/ET
 syfi0iPuODP5kmYs2ZLKU3s7cCQQdXHNRmyIm0KcIPC+YDfSxlyJ1D1PZc2ODiDXMGyJOP9F8koMwh4nu66++1FWXH/32aCeNymamCMLTaxPVGB/Ir9Lxi4KWpVeVfD/WoFRpwuo70ngCTuiiI6IJGaQBE1GIVfQdCtlSr7V7yvhGzl72vC8jAsccQsCzk5ODPYyCdmap5QquUT0V2Ntov6f0T38TxTnh76ykBiAKERbAtEXfqUORi1JwPE9Llx+rPxdkjMRKLqtuxyzIpyievAvC79LHIZCxMUMQ3qS4EigXiHV2l77oOc84d2dqY4cDBvxgH7/CVV40hiPlB6x5pcWEoOkz8v5rZLMTYrNE0MqAnj3iDYHSJvV2eaqgB6bNnnmn69Hml4LKXzxLObbncccomMcFbGf2Tl9z7zY7HaEwgU2M+YJ9e0crdejMBtOuC8gpabxabAGyHsir3Ef2EcuF2uiEf2tvcPIz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 8:18 AM, Yifan Feng wrote:
> The policy names "weighted interleave" and "prefer (many)" contain a
> space, and shmem_show_mpol() prints the name as it is.  Readers of
> /proc/mounts take the space as the end of the options field, so
> mount(8) reads back mpol=prefer and an unrelated remount replaces the
> policy:
> 
>    # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
>    # grep /mnt /proc/mounts
>    none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
>    # mount -o remount,size=128M /mnt
>    # grep /mnt /proc/mounts
>    none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0
> 
> With "weighted interleave" the same remount fails with EINVAL.
> 
> Escape the value like the other fields of the line, so that the space
> is printed as \040.  The mount above is then shown as
> 
>    none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0
> 
> and keeps its policy over the remount.
> 
> Fixes: b27abaccf8e8 ("mm/mempolicy: add MPOL_PREFERRED_MANY for multiple preferred nodes")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

