Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A755F606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5PISUOx
Received: by kanga.kvack.org (Postfix)
	id B2E276B05BC; Wed,  9 Dec 2026 04:16:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADE886B05BD; Wed,  9 Dec 2026 04:16:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CE8B6B05BE; Wed,  9 Dec 2026 04:16:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 710046B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:16:38 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4A3631C38F3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:16:37 +0000 (UTC)
X-FDA: 85523889234.26.A3F6375
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 8A9D91C0008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:16:35 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L5PISUOx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807795;
	b=UsKMjLJbN6J+5beu2hxge1tNtbuWVuUP8wyrEsoJmUf+Kx1aTVEcOq5KNDzUMVasHNzSSS
	p0BJuChlKIjcgj9x5xdqJGpPgVgF0EruS3vAMCkPF3ZjGc7y3CKsVuLdB/XEt0DHKfcluU
	gE88M6tga38peI9kzB/x0MLlPpLMUCs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4ZdcAuKF4Q4UgrLLYcWnrDz/A41w9DmTIVAfRndqobk=;
	b=K/jVFbKvMdhKiZ0t/yXAwk9UxNs9WkGD7Tseo74IFZGLQKNiH2OXoZ8ocHTraKIsnhRE3a
	JjolWNtyoSyUoUxMnjCD9h9Uo56wLzAQt4f8FVBHfNq2wwIR46pd0W5/d68jmO+bHuX97P
	DlK10nzMRyglcPV5pwpXlbGGYkYJV1g=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L5PISUOx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD632448E7;
	Wed,  9 Dec 2026 09:16:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650B61F0092B;
	Wed,  9 Dec 2026 09:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807794;
	bh=4ZdcAuKF4Q4UgrLLYcWnrDz/A41w9DmTIVAfRndqobk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=L5PISUOxlK5hITRLivYASmYZ/ggjpCl098kiwQeZYUxxOw78+ajldUvUg/2ohK7Jc
	 hfvb59tpEcFlCByhT99Q+AqpVUPrsUt43d77/ish1ro0PPVTudPn3Bv3X0OYBYbL6r
	 rUzI5DQ+N8FisQrkKIUtfRItJ/OBAm7UaeEPllFmmb2czT10ALGOnVhvQsDH+P9kO0
	 a7TPmA7+UdMUz3PtyjjTnZL4CpAcfrKd287GrukhO8dkWcVEK9wfYcsVHDmlvIIsdl
	 17Esq7ejAtlhEApNYL2Jy8owzmAh0EBJY1rac+S70yn1Dwp2eDR08IMnWP3Xicq+gz
	 AvoSliPPqgtSQ==
Message-ID: <4c45fdb6-94ff-4b8a-bff8-7cec14758cd1@kernel.org>
Date: Wed, 9 Dec 2026 10:16:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: fix symlink creation always failing with
 -EINVAL
To: Yili Zhang <zhangyili01@baidu.com>, muchun.song@linux.dev,
 osalvador@suse.de
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209072244.1614-1-zhangyili01@baidu.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209072244.1614-1-zhangyili01@baidu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9afk9qe6s5j49sjwx4xy8hkpmm4ddcew
X-Rspamd-Queue-Id: 8A9D91C0008
X-HE-Tag: 1796807795-538852
X-HE-Meta: U2FsdGVkX18CkPRN2CHZO/W0Z9SpCnyHD4/H56jzZp34iqeTgZo0Ezx0HKmk6B5iN0V/UC5kfIKHxiASuMycEBAAF4WmL9Ni4uSTfGVsfXZh95a0rju/qmvB6zarMR+zfB6AnJkUfIR9wzfz+sRPT2ZKxq/xVobAVUxbcDzANdEn+HbKJgEPMMgg3qJSUzIw6pINnkc7D4d1NdlSJDH6bTo8UJVA5RUAgE2cTONhJgJRHXTqccBq+aPfMtw7Kmgh2gPLF6HWB9fhzLuFRRF+PiBAQU+q1H5yFQwz7lb7g7fZW9g0kh8Bm0INLYPKGX5GBHens0ftnHTsTvQrZ2mwQtJPq3aBH/BRTGjMqiF+Nj4qR//IlsI8Tbl2MGTToTW/3CTdLAuHKo42QN4o9HGU5oaRbBzfpe9g+hkLbWJ1gaDaQC6yhZV1ssWzGntekS3Te0OapXx9LtiBwuoPySPL4j8CTZxOsLCk+kqkl+tiLyZnBxbPfplYPXA4zHfXurnvjZ7YsWejWCH3fas9IdCCGh1d2HNNRd1QbGHfVqZvPBICY1f3K2t7T85JSMlEzRCh4QAjjnvFqlqE8Dxv2u3iQMizoje3KPj6Q+rfV+EBG8T64bijKuaFI0ncEqXXDVtmz4lSrlZN+ultCvFi6TSPOxvbh+Pr+OJB6lSBcOmaY+/FvpSLlewS8P5pHhWylQrNwn6k0NgrDuPvHA3KrLo0o/bxlgbSjiQ3RNEO0fQDU3e1hTJzz+KSs00wcWCDp3I8xOKlq8HTGsvJryXo81s4F1Tk4itXsBwQvYes1CIA7RVfs+OyiKYSWDHytH7RIqzyZzrfLsMa5IoCcReznskvFHF/zRCcbY6NKFSw6v/+RQfahJWIAcTI+T/5hNLNE8NCi5Tm1Tv7+Z4RqGxEG88P2tmi9jStzbVxOjdnp0kLKtlJ6jsg5ZSwotw6odTa5zo75MZ/je+LCVlkbtgFFnG
 sfeY8z0q
 QTkn2qbCSvXEEgfQJJYEe/6arnlTj+T+7N0YARh2S3V+pQ6RQxVNw3WwDBMEoqiyinzW4XIlNR6B4JzzmhJQ6TixBtnCkm542i1nbrsLrL9sEXF0BdJoAkUtjFegmx0YxOn3XEpE7KErniTLnYWXlT01z7ucszlMswYDMAwb4i3iDr/gnZGuwRlDh8khV2akYi85FXTjJcdF5DbUScnF25nRt51mTyf55+i5WpPUYy0jNVQwlgAks0sUb4MNH0cfxHzE0UceKOgjqSnKQvt+iivU/VmpogIWYCldKzZayRjHEUG3eqXtO84rtXCS681KMe5czWc3bVGx4JVjNaS9S4Amldyewuwh2F/+BzVoda1PhwgC6TJLZUyEL6/AL8cE1HSCKLhPywr9fkimbfG1bgxJLG8b7UB/LHsrBmHKp1XF5xkUDa3oycZ0AwjT8ixZQcF7W7TeH7aZ0/MzX+53rQ0vn1kyO+nZnMv2R8DKfSaeo2WU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 08:22, Yili Zhang wrote:
> hugetlbfs_symlink() stores the target through page_symlink(), which
> calls a_ops->write_begin().  hugetlbfs has no write path, so its
> write_begin() returns -EINVAL unconditionally, and symlink(2) on
> hugetlbfs has never worked.

Why do we care?

-- 
Cheers,

David

