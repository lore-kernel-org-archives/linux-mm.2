Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8E96606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 01:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8n4BnvX
Received: by kanga.kvack.org (Postfix)
	id BD4166B05B1; Sat, 12 Dec 2026 20:50:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B80F06B05B2; Sat, 12 Dec 2026 20:50:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A97886B05B3; Sat, 12 Dec 2026 20:50:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 36ECD6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:50:20 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 72CD71C47E6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:50:19 +0000 (UTC)
X-FDA: 85537279758.29.B6B04F9
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9DEA8180002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:50:17 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x8n4BnvX;
	spf=pass (imf24.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797126617;
	b=FOBYf45wbpwFTe+3NEHiAX5w74MmlBGDfe3qjruOMEFgZhIy0MDKIpJzoTkBAYUP0wFcST
	ZHHPxakn3EneDfSCLYPqIk5lu/a2NimL1qFOE5g00mlPjbOSqimzRSTlc5ZRv0QC5DN5i5
	JSUQHmCMq6/gjSYnl7Lh3wZN+BCf/x8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797126617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=0dlGtTTHWXYOfTaT3kFBQLh8E7lCNdFYYEAfNE9xxeY=;
	b=7SLHsQ6Z2zhYWXwvLmvup1B7H8xTprAYtXMsSpzd0yPdkkjtlaaphZkjBKPKcZsu/NE6jP
	VzzueNaBEX64F1YnwEdsMcrXMbbvYBws+oQrxZxODWZWYl/41ETUDVtep72GZjVINZ/leW
	GS7vbuZiULUs4I6LCRgl5pnK80Okv+A=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x8n4BnvX;
	spf=pass (imf24.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so2826461eec.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126616; x=1797731416; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0dlGtTTHWXYOfTaT3kFBQLh8E7lCNdFYYEAfNE9xxeY=;
        b=x8n4BnvXf3WrXs0erC372PJnHx1VtJ+EsA1G3cF9ROauxlz/kAYKhMXqUOifsIpAmJ
         AzgPGhOKXw5h4HTQ8VlS7ULbobhRVBkDMcHezJZTbVenKptSQWtcMKxz2u9iFAitGdPX
         7cJNfGG2x393glmakTC7T6HXLDiJDrGS4B8sXXaseKeIxDrAMf3T5ytRqpPQ14JrSlms
         5Rhv78PA8W7GrZdpColdzFIi/wY1Lu6oS8Ors/QwOUhulVt9nJqJ1+4WdBrmVQezFTWM
         LNqP5tZWaR9MVAvxb5/o82HiBGq5pLLdMVE/nVHDEpcT4dlpN9YNEM8o5UHrIl6kF//9
         1I+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126616; x=1797731416;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dlGtTTHWXYOfTaT3kFBQLh8E7lCNdFYYEAfNE9xxeY=;
        b=rQEa+jDuPCaL++/7nPGhH9F1mKvsrJL8Wujxt3pa/gW1LpQDI+QDa24g7aPPwIr1Ek
         s1tO63GkCuX0rb3rtSQT1SWCsy1Jcuhx5UDVSshBQyjz+4zKaVGoBSVeSmfnGgQiMmLT
         /NSI8sJqJAZpdYZZuc4Pw+xnAdezBBh7udChUaNFkOZg32tATZB3IY3VHpMfMqlUyzLS
         hVqUhC16OuKknCIQaAJBc2lLT4NpeWvlfYjTSBJlhwIXy0EvSBNLMrOHd7Jx91uByAuW
         wF7/f28t4mRcn69CWff8wnc/i2edT1WIXLsGUdqfhvcWk4C9P0x8kLbpQOH+Qnnwx8+k
         MtRQ==
X-Forwarded-Encrypted: i=1; AL+hErH0ZKrhZM/PobrmyiMf/DddcboBdiHcIXq4+pO5uiMV9RUO9MMYilD5x4wbJFtCdKbHKq/yRQEv1A==@kvack.org
X-Gm-Message-State: AB4q+uH5fHoDL7PPjUnqZL0t0qkE66EgzvxEvyUzxu+jR/F4/grQR7YE
	Qxfa5MdOnGEdA52+21P/xGNInszS2uuRjJv5ZVqCxIPFfXhURK0T5SbU
X-Gm-Gg: AZFdTZcHZ12wmYRPIU3hVBeTobwZymsEBo/SJB5SInKjqYBDwX3UoY0bHHgRtPXPgCX
	qwdrziECjp7RU8DNQkBNnR2RPHa9XsAfXSw+ulxeRZQZhjE460C5hVKgO5QpQK7noJS4XK0g65b
	E2PudLyi5h/S0h30/3iLXW2PrMhYpBAYorNuvvwhbAn/M5x2GMQ3oiTho+T9Iy8o8kNojV1mG4C
	2cKSsaA+Ho2uVvvDLKpidSkD14JQp3jxZUfW3WNVEstNLsopPv3fnm5PsNZ6PygZ5ZZk/0lvdS+
	bzSqCVyLscCkmcrJXERAdAmhJlfEPXZ5Lr0zPRsrAAfPuXhKe1Suu/TL1rxzY/ELyNyZz+PQ3rY
	SYdx5HlKPFsznmjCA2aI3P6lQRZEXo6oTRnS2oym/mJBLZeFp9CqyT/ybmRIfQEbkVpaA5rePWu
	B+mhD8DbRxzRImHgJfXJv/58vVLdKmArU6/YBF7n/OEvop8kcMd4VHsO+mohRIcAfJHgL4cDAeP
	jWykDeHaoQWtSA8B+1P266tSV6xexOvvGM7exT4bsiQwviU4WHXwaIggfPuAVNAyBI03+NQn2l4
	YwWT64ZokjaPxE6ulcT0l4nbiDw=
X-Received: by 2002:a05:7300:730c:b0:386:b894:f6dc with SMTP id 5a478bee46e88-389f61e47c8mr3726278eec.2.1797126616424;
        Sat, 12 Dec 2026 17:50:16 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm12141704eec.11.2026.12.12.17.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:50:15 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
In-Reply-To: <20261205032627.4745-3-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:19:19 +0530
Message-ID: <33s2uezk.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-3-songmuchun@bytedance.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9DEA8180002
X-Rspam-User:
X-Stat-Signature: kouuuwnqfo6ums4ajxyeksj9uqy4dww5
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797126617-138216
X-HE-Meta: U2FsdGVkX18ozCM6W0F2kgz7xGLJuZ8pNnL7N80i9nGGeh2wco4yjSJgSTVkmki+FNRuDkrHPeNlw+A9C26XBAf1gY+unNR5P0HZM4K/rnWBQ2dhiuYl6RI5En+ZCwWABoRml1aEw2cMGOp5bibWVSKfHHQP9YyqB2IjDFS7UpBIl64zBpHST4f/8UMbLN1XUJD2FCfL+oIKDoMpDPDluG2wCDc9SSo1UzrL0dDBe+hrL8OrlEEl0q9hgSgz1/RLw0tJw5haMisbChgFwY8pQlahlb8fZouv7yEXwtOpx2xPuhhvbCnRBO0fbhwhDgrDAmv38zMAXhVj3jv2QBDRgSqv9rVrdhpypjdB4RLSW/oNsLUPt5SBPzVj0E5QcNJWDxnJ+LiiuFTGdF4kabHNYXwV6c0m1cmiTn8AS8hcq0vJEPaiNjhyKxn3meJbnWeUzYLH5Q2YokyeSItl+NjEZgHnH3VjP9QcDgsv193d9fNnspau/+jBMMZl5LTX4WtXt33qrAs6ijNufIjI2mB/0/Haw1Zx+OwNaGm7yXNL4XZq3fpKCadB2WEKakqiJJU51ehJ3Zz/UQoiMk+8fIISzBoi0IH90lXayDJFNUAEJfp9XnKQ926PvCAhg9RH37feAp028f7ogpsW8UxqegqMuwusrQwhwXxA30k/AblnjWNO+FUdt2UvFAyekBNQ8bf0Fuc/07QOeNw3LiYNcFwqvDw2JNP/wlad5eR7EuYSNDKVeX5MXIjylkkE+QZh62OqkR7VCF8m4n+J1SLDsFPSXwUA5MrmE0/31911sFx7NojQa1yIFGhTmPumkDc25Jk11aj84Etj/XfiFJpQgr+GV0ITIaIunQZ+pTmID53LKmR+5hy82iObIg9jUvsuLe3UMeHX1jusgpGqOVfMZPSNwY4+mOWgaIr4qIObgIsz/EKQby7JioFYTGckeofmmR9X90qKcav+3DBDs90dFtw
 6cxQ9wql
 ssJNgRBk8DMcQ2yJ0jrkupX8OiHQ3dXtXWLej3wSq1TI12eB6TvTGBxVy3CxJbZx96XS4TQuyBGtuvzk50R0Fy3F1UmBFDaasPnZOooL+EySyTQTluJ5ZHlfXUICOgOe6iCo4SdklI432tDQmX88u3aZGBDR0eaadso49Bmp6o/UXT90iO0TwDYB9DfA/e1cAUzZLqqpVYW5IqOabcQTnYuvHvvwS8M1Q5lAIpgplMN57IHzdewNxm7ROcYNUXhG7rgQMQM+Fr6ZLexDznBvFTrD+m9MseVtL6Bkaa7POayHP8m/aRNLW/gd9yUW9ZG7nL3iPXDdqd6G7SYwKAqKDICbQu+3h8MLZkdWzZMQQgBo3o1VaUTP8gnFlsSUmmXJAswBOatiP5qZBCU2bea2KRScVmRlLP6HB+RxodsjCPVOHL3TGqsc3Xl7KmZq57LvYXtuNQ7JgtT0rneHsu/Hm59hLOZQoGAEwurNy+MdF6XJ+cryf1ulzGOU6ojrM2MXW9p2WxsitvtKRNvtM/qFuULTFncH76+GcFdUxiETWQqsFiTQho3Xh9vtfD5zv2KfJE+bS0vVN3+2z5abRenMMbev5DI2GZ6a+TpDVl3eRqeW5sktNeImBN4WdtxxClIq9VlCxb65Yfi4vkMVK4fQtty9tFPpeYpw/EapqG5xSEq+c3HT4CHBSPMUsRx538+w8dZvGqIzrARMsR2BH7zrJf/shySPk4bhRi53g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> Core MM page-table allocators take a parent entry and address and return
> the next-level entry. The sparse-vmemmap helpers instead return the entry
> they just populated, leaving the following helper to derive the next
> level.
>
> Make each intermediate helper take the entry it populates and return the
> next-level entry, matching the core MM convention. No functional change
> is intended.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>  mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
>  1 file changed, 37 insertions(+), 43 deletions(-)

LGTM. feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


