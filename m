Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E377606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Swdv406t
Received: by kanga.kvack.org (Postfix)
	id 653FF6B00EF; Tue, 15 Dec 2026 13:09:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6043D6B05B1; Tue, 15 Dec 2026 13:09:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F3DC6B05B2; Tue, 15 Dec 2026 13:09:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D6FC56B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:09:34 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6554BC07FF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:09:34 +0000 (UTC)
X-FDA: 85547005068.16.7AD8A80
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf25.hostedemail.com (Postfix) with ESMTP id 80137A000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:09:32 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Swdv406t;
	spf=pass (imf25.hostedemail.com: domain of skhawaja@google.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=skhawaja@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797358172;
	b=Jzsx0LHBrlKxgrS/BZTxgAoDPpQpipEoFK6PkCy+VdgcrBsVr39FEmFyE3O19eLKkVebM7
	jXmeR3S+L4oywl0TxqG5Mr0fAe05sjK5PH044ctcV3RZ9hZkCqiuqVUjpQMoenyzj9ULRu
	5LSa0xJhMY9wPKxt4OloOTXp9jQf4ac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797358172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jkRzF7HmVN1wwTrroCDL+f4+mZB4a1h0jr+ws11eZs8=;
	b=v5XIpMH/wWrwHzHpwx9YQiXRIFZC1lLSu0svZ8VmmM1vpc5UHX2zOJoRZl0dtMrEKArulD
	tzSDj9lOHkv576ce7wqNshC56+pn2uVfiuR9O/qw1KhwvEUmWcakJxs3HGZ5ql8D43kwHs
	7gmmvQ6bhGaKT/+kR/QdWF6uJXo2v7Q=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Swdv406t;
	spf=pass (imf25.hostedemail.com: domain of skhawaja@google.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=skhawaja@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f048bc09d7so83875ad.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797358171; x=1797962971; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jkRzF7HmVN1wwTrroCDL+f4+mZB4a1h0jr+ws11eZs8=;
        b=Swdv406t8xQF7uHmzXIkhcpA1dRDit2RvUMBkKsgh5N4PObUjzu9WhqihNzkVnpevM
         vP0uML2XmUKb5yEU9/xKwyju2DdQtBVd4AYC22tl2A8WSiaUOtKAQeep/yhijEzGZT8u
         9qlrjdr6bL4mfo5g6NW7+VMEgimQ2SOYH/z7PskB/eIRpOue7wTNun6P5pk+dIVnTFFB
         GORhes4QDQoMUHrNDDd7F6kpwADiPSbpcK2eV7TMum2rrjkbCw+Chlcp5z77K6+5S+ls
         Y9d3mzYrP1bYR1/TcLf71IJ6hSFo9Tl1vke23Xx3U8B8P/pHs/7FjSmvM2l0VCRK8S6Q
         yNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358171; x=1797962971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkRzF7HmVN1wwTrroCDL+f4+mZB4a1h0jr+ws11eZs8=;
        b=EN0LY1n+PJC3BQ+Ct8rwIP1ddxUn97LdEkT4puK5jibw2RsvLfu7WOZz1MhbW2zkGD
         rEmxzBqMZADVcThzcmLC3xpDMQA0PTrf93VvY3xUNngzgRpl/Q6bmebx9smSChSmY94m
         l58xrUrY5igJXpLJiGFMAU858Qslt0aXMkamkTr1Es93BkQ/LGXxs1n+BnRe0hFiVOom
         fXS8OIg28+AlIDqaqJgFUoV30co5jXJIouuvTWXv9guju/bK/tGQqYgK1sz2vK0ZY6tR
         ZrHSQjAUwYug4PMroxZUaBov1dhjLoSOdK27unc56po4T11UGWT2XoZF3kODmJi8vsxy
         5Uew==
X-Forwarded-Encrypted: i=1; AL+hErEK8BTqGsgcMJhjXVQQ9g7bs9rf6hZYJ41V/G1YXxSPo/gPaknbpgL8kdTJT2VEqJHQ9QIn/WQYKw==@kvack.org
X-Gm-Message-State: AB4q+uGlPK/OMPNF7sx/uObuASsNqO4qjx6aaLXqP3WS600kZ4eo0/Us
	VcUmJHLngtKZ4MICKKC9BX1IHxIf5LhRPH9/y6ILGUbpwOkzn38P37YyuRD4ob60hLsirb5QCW5
	S0emk3Q==
X-Gm-Gg: AZFdTZdn47NLsgBro596EwkAa9rkvNJxzbl6klYJXw8xDsS5ds8AfTYx8fUVH6z1oNG
	UEsdcvkpjB1h5Do4D/qUEWd+Nl/LOPg45FASDN3W+lTdOwSVVdi/UyMn6lYzfqaQ98Rz0I+OuFi
	tc7kngQaP7eZJNDb+TyE+z+HOOrAkOQelgq3rB83YNFupB/KVro8Ko8Sx5oxfEhXz62LChlRd8m
	IFQq5qi1wUCPEv4/1Jrp8dk8mdsB6FWkHq9bJ3+VEQ2eCPmWi3tl2+4RfmI+AQ1z2gE93ediBNj
	cy6PR1nU6uzvDBuUtu9qeV71FCepcfpau8dFgljOfTheT6DSVlhJoR9mDCC507co/gaZzoaCcxw
	jlSEeK1hyHxHv3eRKYKAXp32Aktbr4urxDT9pD4Nbc/HaE576GXXdZ62CayrcXoYvLQXMe4Czxr
	9Vi4ZjebmmNQODFvaV8UZvjA8r5yoUYi+ILY02eksYdQDJiVeAYfEzRnKiHraHh3hDIsuRkIDDU
	HAIqGldUrLpAOcW0u9YUvIIkardVndhgq2KVIf4pk/9niXi/nvX5t0cNQ9GBJqJ1+FCM6jOnMIS
	PI2tZOrrIhwdVPepalgqTwrd+yk252dqpVkeWkEzDKFrJOAZ5eyAMz/t37jsIhqYDiTHw0TTiGA
	J3kwxtT5V3+TsJHeNyGlh1bPlqaK2DIW5IAsvhBnxao8=
X-Received: by 2002:a17:902:cf42:b0:2f4:7ac4:8532 with SMTP id d9443c01a7336-2f503167ee6mr3560905ad.31.1797358170799;
        Tue, 15 Dec 2026 10:09:30 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm5368906a91.14.2026.12.15.10.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:29 -0800 (PST)
Date: Tue, 15 Dec 2026 18:09:26 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
Message-ID: <ayGBOgWFVb-gjbfl@google.com>
References: <20261214222854.2845225-1-skhawaja@google.com>
 <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
X-Stat-Signature: juyr7orsswfurzefaf8cbr19epquj98y
X-Rspam-User:
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 80137A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797358172-18741
X-HE-Meta: U2FsdGVkX1+RLX0CaNQ1TjxWL8Tyg45hFP7D3hb5oDw8T93c6NbWOLrMWBK6CdMzWroIPpFfYMG9n6jA3QCKS+qd7iwSCVJzjlt0xejmZOGRIp2omMCRmBSBKkemI2xP6sQZjGmMvQBhtDUJCjLtr7m0Eey0TK5LJU8t4RKahO4n/LttEsMzFXi3SJx38WKt0jCYXEnMhSmt+m6gWf805kabiHPSlOCchdB1sSSdhHk+NHehXUG6DnCI1n1lA1XmZYjaIc9GDxSxe0rVvFE+2RLIUOnbEQb2TAyvKiQBKvCnoGjtQAe8tcwSg8mblJOt+O/3neGJbVOpBTVTY4fIDh2PA3cknt2IGzNVHeMbCsNpWXy7jWlRYIJTiJjB8dWQrxPwSNN72vkl5QMG313OJ9snoOVwgunCNfEy8jsWy2G8Vd57KyFxehfWDvYAtCP3fxpEcYFV0Sdzxm/b/ZBBj56Rgf/EQBVkbHm2eLD4thO7zcda2WPZFE//8jv2LC6jAqdvWL26xkv6A0w1/CRTteq29QZgPqVvHDmShglZ+lBeNWkI1+ZKcqBLH8aoc57Ifka91JnKxv6BeMnV94ad6+sR3xC69OMfanyE5DVNjFqrmgI4S8/I6IFDHpRGQICIGvIw0/EOws3L05yqFbPLWtDY4DVpWfiM5ysO8kyLRFfsiaFyFhM6bXXghfFHk18ujwdqJS/NmL8bI1TAoPeWYmHXR/3yOwqLlV8fxn7as0n/h3oZ6+9TZcpbTqkPFlDzvpxeTjBIoGSfa3pNSm7DOSeaUkreOycoRsOhSk5pQztxe7y+vefLzcs+4fVa81/PranHg0/UfR1X8i9mgeItX8Dn6iR1JEXm6Z2I5RzXOCMITYVD4PXsvKP9cWFHag/CA94Tm3GLS2YpWkmb5dofXGmNW6XDpeqnjsfzO15AHi55+tvw+6gMsevvJM62GefxJQU8I3N3E5T6ITq3tqE
 qtQP4mb3
 5hgD9thGr8BoMMAZymYplgt2E8ZEndRHAHmz0BEgb2N4kFr/Tv1E0vE1SFax1+5OJGb7xgQjCzjbq2xcee6G7jYcffEYxBwCnVIB+zW07E8CH6dB29CFdxNyvv8aO0haaHbFrdx4ea9QNCfl73lWoshFtjUlOf79J9/jHdNiDdVKhk0O2VoPIZyJOy9N860zyEBsGwDt2XCCp+BZBdn4A45JaxhXxjMg3AdaRBIfxkPMCSJavcE7X/zJwg9OnnTM/IE7tucNVMIgIvoKWS5BaRLtr1JqEbHdaxIFovPT+kBKSQr+bnE16dv4bb/gxLKwGWqJBuPlZfSOUKmIdhjM7SCbFlN2D2XaLO21lBvZWLyIUv1iO08Ldgf9lenDJWOw9LbFZR1vOTA6daTKq6SObN1K+4ePVVXQEyq/2PMbAfWLG5poVeEmXstA5Wi8jbbFhtNyTfnph53QqFJ7yLWc4UNjM7jK/bt4ZA1ZuY4z3cTaO5a+mYdY0UR9y1U1qC0N1wkbu+KOO6ZBSeVxEhoM+kABXuEKtzI98EFIaIM4PvOs9NJla+cUmmimI8FUARKzBW3Jl8lbZQ2vUuIyf8C/gpdIIqXl2V937h9lVmEFnSspQffzDrTnXVQpbgeOVt45GCt5Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:48:12AM +0100, David Hildenbrand (Arm) wrote:
>On 12/14/26 23:28, Samiullah Khawaja wrote:
>> memfd_pin_folios() checks the requested range against i_size once at
>> entry and then walks the page cache without looking at i_size again. If
>> the memfd is truncated and the same range is filled again with
>> fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
>> finds folios past EOF and pins them.
>>
>> Check the folio position against i_size under the folio lock, next to
>> the folio->mapping recheck, and fail the pin if the folio is past EOF.
>>
>> Tested with a reproducer that truncates the tail of a memfd and fills it
>> again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
>> it into an iommufd mock domain. Without this patch 121 of 2000 maps
>> pinned folios past EOF, with it none did. The iommufd selftests show no
>> change.
>
>Why do we care? it's such an obscure scenario, and if no reasonable workload
>triggers this we can just ignore it.

Sashiko found this while I was working on the liveupdate iommu series,
Basically this means that iommufd might have mapped some memory that is
not preserved by memfd as it is after EOF. So this might have UAFs in
the next kernel.

This might be rare, but maybe we should fix this? I can drop this if
you think we can ignore this.
>
>-- 
>Cheers,
>
>David

Thanks,
Sami

