Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DECCB606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYwuh71p
Received: by kanga.kvack.org (Postfix)
	id 11F106B05B2; Tue, 15 Dec 2026 08:45:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A9066B05B3; Tue, 15 Dec 2026 08:45:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB1406B05B4; Tue, 15 Dec 2026 08:45:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C2DAE6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:45:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 44D40A072E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:45:53 +0000 (UTC)
X-FDA: 85546340586.27.F228D0C
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5ECAF12001A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:45:51 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MYwuh71p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797342351;
	b=WyzEj1OBwW9/VipBRaJIHW26tUs/sufKiFdsQLLHZXwyuzd1TQnVj87yDA6iWUeaUX3y8W
	ORGZbHFPU30BfCCaptPPX8QbxfN42vXzfVGkGLKrklG/HdHARTznZUomfOhGnWCUgwP4QR
	r/LfEUFCwW1kKkcfPfTVAiKQlcZxNH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797342351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
	b=tH5H9WN7yAHsrE9IRjMtmd2fdDtRae39kvIESkrCkFwF3/rLET1oWR3GZ9ccV+lGlzkh7B
	nmnJxs96M+W9I6i7P3ojUhQNsf2udQ9dSvOwrBtj+PANl4gKAP0Ku5g1oo/qE2uqqExjzz
	jVdIR741ridWVWia2yNVF6udqPKc7go=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MYwuh71p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5602618c06aso7008281cf.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342350; x=1797947150; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
        b=MYwuh71pRHmhggYQPxWmG4xGdipCS3IuaNHa53vb3lNkRl1e+1F8Jwt9TaklKriRNw
         WnRQttZKp/aMe+nNoldb/IHBrHKhTJJ9KD+v0n4CIEQCNjeEQTJgmnUIfc6ZV69KPm3H
         4pyMAKxT2LStdg4TDJEow33Fq2S4vJEZYwxU9X9O94MZIn9A8E/thGqYzfxqiSX0xHne
         DWMN2h1oJb56ICViCKUJboG0gt50A0U7FGbFyz9hIr/xf7d9gAj6eHcs46VKxyNe9JBq
         lN3227PxQPKWunaQm513+MAQ9NZKYMVAd3dRUz68tHe5uHqxiItFfCJIkVWbWFOYBMs/
         ECiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342350; x=1797947150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
        b=0GxPCSsCWaieD5x2WBI24GSWI0krAY3axQwrdWmg2qwi9XFw2Xq34Il+0Y0Hk8eleT
         5U7OQMB449VOxY6A0uB/3DrJgpQ9fxjnEvjc2AoI8rNSJPyNIzOTyJld+iriHO5OTbi7
         +dipz+sJdlsEfiCNLgftSnQLg2jw7gXxXacme+QIX/p801eHl+zNncI0w36tBNpRFNSr
         Z+ENROnCHWX+Kif9KT7lWS2Cf39EhZB1becdACuQikA8bdKEqdsCCNZMe9ox0x9CX5Kn
         /QedckpzSC5A6ax1wk8au8cDUC67T8dC73lBH9VRXbqfMSjU3xOLg5jWgz61+6Bi3dSo
         NGTQ==
X-Forwarded-Encrypted: i=1; AL+hErFvlSzkQgomz3Q5V1VMDAMLtvJv37pOXHYuq1TyvBuXZ0sTporIA59iZnGBADZWyybCKChvSySDMw==@kvack.org
X-Gm-Message-State: AB4q+uGP0Rd3G5LepewzhDZO7xOq3QwV1kpRJPWJAB7ZXKhYZeHwaZrW
	6DhN506JQJ3wncB/fN4QtZBh0negs7BDPU0mtOBIwfO1T7/WVS3dQSzIVgz5l+dXcqRd7pYn
X-Gm-Gg: AZFdTZfr+dLQmJeOdnHNyl2VGa+ZJ/040phcSzO599QQLB/ybtjjClz6FS8FdvrOs2x
	DiN+eCRY6ROmAV7ir0Wc/iVpEtnvaBpJ7UnHgK+3JRvYdGRxZeMxOk0qxRM85L4i4JP6C4TlK2L
	LcMT3QcbPgfpPTAQp86u8AbSG9XR+Phs2w49W6lsIfdvNsZ2AKuNoTtBrZgEF6vDMwvdn3w7Fbp
	EnmtxASAZVcjHeVj1fMmLdAjmOpk7RVkL6GXTtRtRo4bNYysCRuNdaTjilbtJ212f2X9HcoOSkl
	JACGVICtxAfVuYWqmIl1FlgFQ9sse18h/QLublbN1qifaaG8gmmxBwB50q+kTAgrjgcrujQlGqx
	J9WTFzOYW7tm9Mn084Ay9V6lJ42L/3rQiSbSGEBtJE6KY8ygyTxyByb9dLAI0VE6ufW7t5eFalq
	jTHKjHGkpOUw1taKh3xROTMYdwLhYx5z7v66HdG4DSJpY/8ENSmDzwLa1AIp9sBxcWEovivEyzy
	pI9AlYBr7vRAOELPbNA7TK59FPzmBTfbC+0H+KF/+eTFdldfJOqBXCc5xfmOGilg8Wy+iZq/PgX
	ocwwXFguyu8/41/aNtE/MGmWDUEVG/1reR5J2cfRyBxAeHU1A5IMdy0UsUl7Z7L7wTbBxDi4aJN
	IkK1SLP5b6X11hAmddz4OFcOENA==
X-Received: by 2002:ac8:5e0f:0:b0:53e:35dc:9bd7 with SMTP id d75a77b69052e-5602fe0eef4mr36555781cf.61.1797342350276;
        Tue, 15 Dec 2026 05:45:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a03b10sm11017666d6.16.2026.12.15.05.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:45:49 -0800 (PST)
Date: Tue, 15 Dec 2026 16:45:48 +0300
Message-ID: <0781a8252e9e82bac8ba644e6005fc23.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Kalesh Singh <kaleshsingh@google.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Park Tae-sun <ts930@dgu.ac.kr>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when
 userfaultfd is unavailable
In-Reply-To: <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
 <20261102100211.141831-6-sarthak.sharma@arm.com>
 <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
 <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5ECAF12001A
X-Stat-Signature: 6yong4rrnmqo1mhderkrmjftpd3ncuqe
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797342351-214806
X-HE-Meta: U2FsdGVkX1+jWwP8Os9oWRL4YvmjoT8n6pmQY818iSGVuRrKFguItLFiFJaHJfEqNMfL/7z7zVWCX1K15qbxGmxNoK3PXr/yDM7P9rZAFOynVfNMlqKP3AXuFpvWVqKi0M/IKjCCsC0zl8P0/ZJAk4EPAqIkt5XLtRiZ2gM1asfgnCe0zqhGzZGOv0b7yeGtkbSqkx3HPXlA6Nc3auxizSkEjm/5vaRztiATDROiVT/HCfTs/oEvhHF899/9S3ZcSDm1/dIa6ioqRzVZLbdXJc8M4tp5YSojtqDB5PmWyWO+7eLIxQKorlP00PX1KCW6bpHLY6cTPA0I8Gig9y2mwk9cqfrOiYv6UYt6Mvj40LXXImtCKeuMfuZcokELRVT49K4g/eZtxWu4L+k4lpPFT95+V2xN+yvJwmCufMa4+LD9dLsj44UmTsvBQtOf0EmZ4fMUqlBhckggK+CIK9cKnAFMrgIXK7gHR+vfLQRg4I4p8sp13Dq3Q4nqqCQZmrMA6PQkUHFyYsw1rWmu+9VAeb/rGIhzETl9HWMXYfvOkV3AeJMRU4nXN+UM+6fmDzx7deAjA7RJTZ4vKMfyTGESpgy+kA0yHsntUPPMs/aHxn5O94qa4acNw6HDz/0zlBZG57ww0ZGwEMwnU/lGEyJa67YwaEZslZiRqdQHn+sGd0nTvINRBYe7uRhqdeJxeri24/MQ0myTdxjqwjL8/pwEY7urXbkhguYzzfp7OGS0/ZpbxK637Ai5UGXIjgvzu7mVUB+nYbygzeU/LCJCaSnu15if6ye/hlHGhFcUEcSpg7z6jN3I6NI3i5go0daWofR9SXO7vwGC9G1mfwskHk1UVaIzISZr7hZ9SeWy84YabQapHsb03QKgco2z/LX0T7Gm6v43hM7tCrDLsrShnBzlHCzRGL9LHVA/BNBoRdDrKO+wswjSnrTmp3JPWZXXGrYZP9HU91LedzAv3gPuwen
 paIy7hHf
 n8CNt9IJ4DltItae6hid0S50R1rj+FR97qZTKG7807FRsxzDJo0ttOU/0IBZqOXLGbaEwrhgTyijjnCUPxMqQuaUHKIx7z+LVGUUgcs/VYfqzVA1Z+tl0OadC9rkJ0MYc0pMp30wpY6BK2zMar2IP9Gs96i6iBosoPLSIiG8XqTiKNqlVkBwKKim6vSgHF19KOMAD9XvoAYmDtWdrTMDHi7Zc03sfVSvW39G/CgLOtcyJaMSCtx2Wb5G1QsNCs0wgMxulL3Wph8CkdjxTDjDmIbvKpw3F5YVfvBJy8/KWMmi2fhImlgceIVSRtQdc4qmw9yDwZYh/FwoHiUoEO7qF71rHRdRQo18S5p+7V/8ViL5D25WhJnn0M9nXShq/eEcRcr/P+FcoUjMN/yE6YXZgoShdII1hyOlkK0EGR4lOcZIFvrlkqj69G7P+9GTc+l8hC35WgzdkWS84R2hJEM+TfSfdFn3uJQYaaUHqbWNyD9YhNPr/jJO4MnxEA5wUtpzIdBWHttxDGUZKJzAEYHpMrcq6WW0nYXTZlS2Vxj7QascwBbnrsOM0h9tCixOsk0dpDI/M0fR0iTjn6UyQ1nNSxMTqRN/4cYiph12NXlQ3tzvUKsBx6J1b+/4r3Mv0sdixc/Xu57E34gPE0IXrvveLMwQAK7yDLLTLrvU2Tm0tETVKcwPIi+eD2wzSf1SrDc1jqKO9ky7qsTZ4HvgFyHTVxaluGlriZDnldxXaN9yxBMHc0asNb0G1WXC3gHKTbjKW30gZGfN0BGF6bE/d34ZpxH12cUZe4K4qNIpLiK84uoeTpoM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yes, please add:

Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>

I tested the full 12-patch series on 4ec72f133408 with
CONFIG_USERFAULTFD=n in a 4 GiB guest.

Thanks,
Nikolai

