Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53684606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dp58Y8a2
Received: by kanga.kvack.org (Postfix)
	id 8B06C6B05B6; Tue, 15 Dec 2026 15:00:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 860F86B05B7; Tue, 15 Dec 2026 15:00:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 776596B05B8; Tue, 15 Dec 2026 15:00:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AE61E6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:00:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3E6FE120F02
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:00:29 +0000 (UTC)
X-FDA: 85547284578.21.700F1F8
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf05.hostedemail.com (Postfix) with ESMTP id 3D91D100011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:00:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Dp58Y8a2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of skhawaja@google.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=skhawaja@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797364827;
	b=Jw4320tDjI7+CY4AtHpOWKs9c/LvcarNSwJvIu3u51R7NePOMK1Nt2AiF2qTj7Ax9ZC1eO
	qxvvL+h6xuJVPjMsNRHLHURBB22zcgRp1WMJ+C4BNSMMi5zIXmfGhVxOCIpbgY7TWC+HQ1
	PHUpm+NUK9N5CRWGpK/en8o4/X3CAxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797364827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=51XoOUr/tKgxSjbspCJi2NqLn2+uvcIKLUODW1ulwRE=;
	b=uu6yA32gF2A2/WiqtALdI/njPBqtAxKL/6/oHaGKISVGbgfWW1dPJnnRsEJ+c/XCrjGiLj
	zF6WVfCzdVsHiTIgKCqB43yHWeX2+G7FL9GvjDbdnPltqKdfd+nt/V7Lwuqrs2bCCD+sR3
	CwlY3KTedEo+jVVnh4kkbN51ov3LziU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Dp58Y8a2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of skhawaja@google.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=skhawaja@google.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f146d5607aso8535ad.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364826; x=1797969626; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51XoOUr/tKgxSjbspCJi2NqLn2+uvcIKLUODW1ulwRE=;
        b=Dp58Y8a2hsy13E9WmmOxrFBVrbvPB3ECaIi5ofW0vjAl5AfgAQ2Uc7GNPleL/YRALQ
         ud8t60m0azP7gBfDZXfW1VVTNBx7BqivqjX/P8QDKPYcFh/unC3pIkNIz11Ss7jXEFCA
         WcM+VSegiPXcBqILK+6BzzcHnieMhmE78vI09e8OqFnpFiP1MerLoKqUBUIMNVevvfjw
         0Oo3wMkc0QGsrS7I63kSb4uyTF+lLcGT+JBVILqbH3dg6LcK+vQ6HC5+0Kabxh07nSSS
         AFUsBvg/vl+GlbSmwkEO4dSYPPUgq7be6gi0mm5eju/YxslwSpItnU2b4h+eWQXTIESs
         kh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364826; x=1797969626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51XoOUr/tKgxSjbspCJi2NqLn2+uvcIKLUODW1ulwRE=;
        b=2Olr8IMppS4PTKpRuMwiJiltPBe9pvccVyz2xqd4upFCr3TC1pqowkymIKss0WKU14
         mRaHFt5EQzwCIvXYHM6GOssUeeqdqEeRs/4Huo58u/0XJ2g41+O43jbVvqDKZisNDYy2
         Fi9UhA50dAu9QTj+ZTy+84uDWBagDQ+Rh8MjQY2YvPqroIhxhNf0QwaeOTcHO/6a4kOL
         JBPAkOgdbrNZ5cD9TT12xkQLAToi5gx/0RF0H8ULktCpu3VBMUIxw/NrG5vFXMsFtvkc
         Txu7+2+0Mi43bAsTGaSXJHYvhDkEPqrb/GOMB6D4WwndZtatTfrTedcsgciZrD9i901q
         hmdA==
X-Forwarded-Encrypted: i=1; AL+hErFkx23WVHo+zs++CTb6xWBvv14x+GAycwoT0djMKQL36RiPgzovKKwn/VHnzfDJts6VTGCAv4AZuQ==@kvack.org
X-Gm-Message-State: AB4q+uFadwP0ncP/PrU2Lmn5C3bfXNK+JGetGJhcXMm+nGS9+qQHEnta
	9lp4em8lh7zsmxwRzppcV5ekxo9JtY2+EByGPENtD6vIjfATgZmlGUK03+L85ZpTpA==
X-Gm-Gg: AZFdTZeJLRIjUqWRXnjJlkdk3APxk3+EkpAsBlP2C4dqgyiVuX6CskFqbv9fFrRDFTT
	RpJkOeUt1fS+CIiq0JZxYReGOU2KBE+BrWvgye1gpAnh7gJ895J6x7wG1ngABVP7HNXZv3ulShx
	n1zANfTKhrMccpiGNmoAbYFjVqOOWtQf+1UMhnNOIL0xtx7sAj8mb1V7DVhjM5b4IlFdwwQIne+
	w+iFw6ZhSzg459u1Vja2XqtoDU6atWQY4+3tf4Iwe+jsz1kUGTllo+o249QbfQEjK6LrHdsvMDG
	nHRC3y9xIR2xMhxppxAyhQ+I0B3XVcKFgPhnnXGn5t/O0LqbueE8a/fg6imVcLDS7hh2i83i5wS
	EXV3QivhclfgGzO5MahhHTh+UsOpUPkU9PqpSIic0ttaOB75fMkS+07uvX54b3HfaTVrxsK/iwe
	1SfKICyffIQK76J71O/s+QKolQm0rX5cBH7HdAdrsy4li4+R0sbYYzBRz8MTZ3IPJBg7fgUOydB
	31oalJv21K9PxSsITqnko0E70Av9xblVrB4A6vdyMtun124QHdMUWbSvww83eiEOfqh3hLsGkxW
	YOijIIgBLt67yb4sRsB/+RDb3zroYjVFgpMsksMZ+eEnLuTa00FRTX0tGASmzodpsGRaiKzwTu2
	6wUM7JXe+uvyVQqGhKHilk3t9k53P+pyUJ/lLCWT5SNY=
X-Received: by 2002:a17:903:476f:b0:2e6:f400:5655 with SMTP id d9443c01a7336-2f51d75c8a7mr843465ad.3.1797364825497;
        Tue, 15 Dec 2026 12:00:25 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3124828b3a.13.2026.12.15.12.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:00:24 -0800 (PST)
Date: Tue, 15 Dec 2026 20:00:21 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
Message-ID: <ayGWc1xgyE83Oozv@google.com>
References: <20261214222854.2845225-1-skhawaja@google.com>
 <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
 <ayGBOgWFVb-gjbfl@google.com>
 <a8b5b566-b2fc-4c52-8a8e-10ec27e12ff9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a8b5b566-b2fc-4c52-8a8e-10ec27e12ff9@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Stat-Signature: 7tswa6ahqefy7gsh8nrkag9g9g5gw7i5
X-Rspamd-Queue-Id: 3D91D100011
X-HE-Tag: 1797364827-23622
X-HE-Meta: U2FsdGVkX192GlsZ9qoUXut0LkTp0uHwEgf6qvnJIyg/Dn+OtRn/QhREqABWxgqr4wT/qCUGsNJx6xK8Gf/4iJ7ZBQpocRCzhAW+GCcncsy8gGgFaR/F2LXBwagPjYn/mVI9IYYK0P8RELy5X3opCdMfdeLWK01TxEh+EStPnL0FTTpscOlSEx2gGIc1TlUaYXpQTv36UCq1rOYCmVJ/ZzxS8qK/tkCvb9Qkax8EqyM9euYx2EqsmleUR2EtlxqjIcq1nebAJG6q6pB24Yjukrcb7U5sl76orsvV10HNcase8RY4sNvi63WwqW8os2ksP5n8x/YXSDqgPPUkFAZOVRF/6t2f/p74NEdeSwdB8IoExCjvw/kiIoTv5mKuePte8GiPRUW851AQ+u6q6zfPugKvLy5zLjr2kE7So5NMaqm6ekP8JRBugGg/XI7cbgsRtgNgv7BgWkQuSG6NAvuDCe9/7z72RLNQ13eAAUy92dh7z1xmjvfoLR2kNPIBQ7mU72x8j7lowyu3b1boi/rpZh36OodPbLmMtl85kTlXsonVBhyF/6I8qEZROnz+0sOr3PXOEmJwQpSVPXT1uU6fMGt6oDZooOlpfuM60tZfaD2ViqU4olJej5okyklQx+EvXrp5OGge4B4mQwWhaNCcwsCa5YGGm6Q5ZbsPH49XLp0dz6LZeyEwfFFJWyr7M72b/fNObOHFDp8dYCdO0hIS/e1fV08/sb2WwM2P5ahoQ/GBoUdE8aUA7xdeAFns1by4vDO2ckEsl3N/oLsH2yTU+p7ovcCLH1EzD73IoDyTb7aLoQB7lExodRw16OVZQfOqbzGrjgeu+pJAXvme2DRrGVss5DYzgEZJW3SUTyyj463NzcR5GuJRqu5yDcyHM8iC8HqnGq1h63pHcIDj0NmgGOfd+3kJsqv4a2rV6L/ZYtJJoMZa3o4YtLJle5Wm4dwSTvcGiHza7rTVotkhVcY
 ABwyd++s
 zqxJqj91FhOnjnRtGVZM7NFeThPyaBggPpyhXu0qFbgt3zRShWv5nNUQPzoPb13WBmYi/3NNupnwXmsK+xEpwqHbtbTF7jsgAsSCD4fdyzor729vWkHuHlHJ3qQYOeRLrfw0SqZm8hERH0lVdTO6p1/PVMkKLUyGTjqjIExMESpzQAWpyweWEFB/jaIqvh2EIlYl2ims9a8v7ot1nV7nVD+sV+qY+jlte5Ii0tCtCiKJ/f6oK1+YZ5P8KyJidy/3+baH7vCpEDRSpErRRp8Pt6CzGubCszSyuRbeBnoksKlVqA1iCL8BdXHn8i1+4BuJE8M8FFDpjVgcQT5tUptT6x1dbLCnBM+mUggqb0u/zmVwhhMDnk7mZvL7bfFzvYWBmWSjgt5U5JR6L0f/xUO8EDjQiQJ2iglteSKImidfw8Vo0oqYInTldfcasq6QLfHF+EfJrf2bv9TNp5d/5U2LZ+SUh3gsq5ULPjKsElXoWf8PCgHPZR2t5aUYfdANv5ecYLyGU4sLSYMw8N12W7OgLp5GzMY2zOyQcaZrS1lWaQeYgn3jBCuPGPHq+/Ya3xoxEgUelqPHkIzAo1lUsfFrgmg4ktC2zHEBJx/mE73JQCkcNwo96xsV2f8D3eRy0EyOjg0cjrJ25q64mzW8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:20:24PM +0100, David Hildenbrand (Arm) wrote:
>On 12/15/26 19:09, Samiullah Khawaja wrote:
>> On Tue, Dec 15, 2026 at 11:48:12AM +0100, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 23:28, Samiullah Khawaja wrote:
>>>> memfd_pin_folios() checks the requested range against i_size once at
>>>> entry and then walks the page cache without looking at i_size again. If
>>>> the memfd is truncated and the same range is filled again with
>>>> fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
>>>> finds folios past EOF and pins them.
>>>>
>>>> Check the folio position against i_size under the folio lock, next to
>>>> the folio->mapping recheck, and fail the pin if the folio is past EOF.
>>>>
>>>> Tested with a reproducer that truncates the tail of a memfd and fills it
>>>> again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
>>>> it into an iommufd mock domain. Without this patch 121 of 2000 maps
>>>> pinned folios past EOF, with it none did. The iommufd selftests show no
>>>> change.
>>>
>>> Why do we care? it's such an obscure scenario, and if no reasonable workload
>>> triggers this we can just ignore it.
>>
>> Sashiko found this while I was working on the liveupdate iommu series,
>> Basically this means that iommufd might have mapped some memory that is
>> not preserved by memfd as it is after EOF. So this might have UAFs in
>> the next kernel.
>
>UAF for the next kernel ... with liveupdate. There is nothing broken for
>non-liveupdate kernels.
>
>For live-update, can't user space pin within file size, then truncate + re-grow
>and effectively trigger the same problem?

That is a different case, basically the memfd was modified after the
mappings, and we agreed on tracking those truncate/re-grow etc using a
flag. It is on my TODOs for later.

https://lore.kernel.org/all/auTR9SnDLsLVmnJ7@google.com/

I think this problem is a race where iommufd/udmabuf ends up mapping
memory that is beyond EOF. But I think the tracking solution mentioned
above can work for the liveupdate case.

I will drop this one.

Thanks for looking at it,
Sami

