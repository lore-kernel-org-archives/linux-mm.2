Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46C3E606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 14:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMaYcjgT
Received: by kanga.kvack.org (Postfix)
	id 0EC226B05B2; Tue, 22 Dec 2026 09:37:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 076736B05B3; Tue, 22 Dec 2026 09:37:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7FB16B05B4; Tue, 22 Dec 2026 09:37:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6AFB66B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:37:19 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8A60F8027E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:37:18 +0000 (UTC)
X-FDA: 85571871756.08.4BBE918
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf25.hostedemail.com (Postfix) with ESMTP id CE507A0005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:37:16 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FMaYcjgT;
	spf=pass (imf25.hostedemail.com: domain of tom.fw8687@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=tom.fw8687@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797950236;
	b=aZBmVL2iWCUpXi20mxYcYgFByFzhAjzoPPjjHp2CQREHW+G2g8P29tj7fhExXDON+b3+98
	2at2WUMFH/BaX6RvHu+F3wlWb12zUpm4OpRdarvtkQht+2rgFU49X8M6fOd+DUaU06SUV3
	m+5YIHMF9hBsb+VAORA9ST+I3xHBh3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797950236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
	b=UBe5sTsrSgnZIE7RXKiIYxKut6b+fPpOc51gSlFGSy2VqPR59iWxiU84qlPxWp0/MUEsZN
	z5L0OjsAGBan0bbWRXl5OorO42lG4DS6QUK5kPwBVnIfg9g/X6jLlRNNXQ09PTCIjR6FK3
	tGms3tC/D3CgJqyiLPu+cOHtgbD2ka0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FMaYcjgT;
	spf=pass (imf25.hostedemail.com: domain of tom.fw8687@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=tom.fw8687@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so1775266eec.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950236; x=1798555036; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
        b=FMaYcjgTizV3xsaC32vZ6+l3/BS9o3Wub52BLM/ErP9utmGMfubEsdv9cagHXrd1Bv
         8Tq3cHD3c0gWnZDQ9JIvmgdRVGZod0tRrbbhU7HHoXOzPi6MBpZCq9pFfDQuQjgYrAf9
         nw/CHM2JaQuOM8tUTGJpAASIwrulJd/eJ+xoCbimAVVlcZxA2YHhakYUpj559EnNrEyT
         4+PfGvVh/pagVYlpFYDw0lgmJZCl2d9WGSiQmbhbrbRM2L9kTyN5WuOq+XsxfuY6eVJR
         ACesFbk4AypfNAXfcLOTJ76sOlsobOexlyiPlm3D5W+0DQC4NJEp/zT2x+C1isZilEzY
         DFEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950236; x=1798555036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
        b=OtEt8JKfUDEO5hAevqg3j4RgkUrX/L6pwcAHiLzyl8eOn7YURGVI7xYy+pLKZlOQoz
         qzKEow4Bm9n+H9XoyfbfIC76WqYv1yjfk4TJvRzh2rvh5e+jy3FLedliLGlzwZ/m97zs
         azbzNsvMVTCRZOUh2C1NlDUqPncepIGztKLlEMySEbE2dc9G9OuK6ZIQ8Ehauu0QCAXB
         tl4+YTEmrZjBHBU+zsyL2F/EZpj1aTSDrwQwLaNFB14Kun1qTnGQtgBxOQFJEmzDzvVK
         rpxMznSPMRzs1fY2bCEOuByKSQrcmNA+ZojvnnxrVMaoXxzaL3n4P6fLpcks95dFbKLe
         WfOQ==
X-Forwarded-Encrypted: i=1; AL+hErFdHLHN2HucIkLroob4xM9XyXcscCELFiLoXKRNMZV/8cAYiZAuyvlT4QJ5piX9MTpaga+nkLNoVw==@kvack.org
X-Gm-Message-State: AB4q+uGTdqL/2YIKiB26+OBVktxbXtq6QadGdJ7SIzCydJcPK/rn8L8r
	ugqXVwbGDp8ehiz1sym8iOAOKJVR8B/4+C8FLjH3x9TG/Hrfytv32Y2j
X-Gm-Gg: AZFdTZc3TL/jABPtQWNUGJqB30TVx7GqjsXeXWFw5iscTeB2P8hPSUDfzbsOyn3vhig
	kYKDBjewYoErxeUXSg36rcH+JHHI9nLus2qUdcJg0ILslv7dbd1FifnoyrzJjtfkvWNheU6uLpc
	qRxOYtukG19PxB8nz/Qbz2nWcJoD9xgZOVN1QqDQnexw+V50SUBsghtp9PhWjocIB/qj35YxJ1/
	NjnhIDSkyxVE5IiHxAeznyfcBD751zNlLKt6cVjG4UmgRTwslqcV39Q31USrhqG7T7F1/fEQey7
	k0E9k1IpPW4MQY+AiFZlZex1NKrLPW0JaSuOWj4Zb1ophz2Fvgpe+haBRW0qCZNYnCoxK8Iv80s
	x2A9ITkOCw2C1fZaX+x7V3hs8H2j8cX2elSEPKE3RTrpJ4IZywJJYAUJMEdfEt+lnhnG3gRwkFm
	yzToZxcdI4fDi1IEV+BiEkA+qOfkLk8cUGJPAbCfk6LqgDc/Pq4Z4n9JosbjHFgPVFGjJAXU4SY
	292+FBP9fEmSCHhPAd42wN+aF8TwtGUigla5FeieEHIyZaf8nfcckcDyE6ZeB3p9uLamGEVnE2a
	ApLJ+MhvsUo82Dy5xG4/qRE5GF/+7lJHgiDm+GLpDZwIT858WEhZ07Tj2bmVA+fNkyOPVAn7366
	88Qw=
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr3171311eec.27.1797950235294;
        Tue, 22 Dec 2026 06:37:15 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:14 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 0/2] hugetlb: fix UFFDIO_COPY vs mmap() reservation race
Date: Tue, 22 Dec 2026 22:36:46 +0800
Message-Id: <20261222143648.13115-1-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4fec13eco9exwkjqa4wbkfg7ptpp65jk
X-Rspam-User:
X-Rspamd-Queue-Id: CE507A0005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797950236-668916
X-HE-Meta: U2FsdGVkX181kR3tQ9ynT2gCeNWN5PqXX3mnI80hm8KGhJj+PGn//hWKgz8uazkFocxWTys77C+2Cz4khaQTXQy/ocBzy/gSzmMPcpT57ydFKSWlboRBHJnV6HsphdxajPvLOjNMkj4Wog6BR2fhCEaAVh0Y+QxJVTjw034v32xscXoX/BwExIi7W8yMZUtG5ITQ/796AMXvTB/u8GEvhBZrrwtw+3R01SFJps4sRj1S1b8F8AIn0HXP7yzQvXPpL03ebqT4XrLDKIDNzu4O3hs17oRArHClzt3ImWan1Vp+783+t14Ppke19ZkG3qAdGI4wkeUTFfnsBOFcN+y/ziyBPuHCwwltCzV69y5blmArs5UnxNme7c4/LbF1C+Sj1EZIwtErCpFRm2AnwzROt7wWwO2nRGIF5FRgDtZIurGl2a0CtPixJGFf86R5nhTP7AzaOTWMrkcEPmFDpHwgjzghMVZTFtWJ3YtheSiDhUfmkiWRgHjNxAkHRF+paYwPFfahyrorgeo+bYilVWqYNTOTrXk82PvcAWyss9/UfEFox4qWGe5deswYzR8oZPuEgn0uRDIJqxpkLllA6bIjVrOWoI7VlZInnjffdT88rmKN2bNUb1b+xW1MQpJ5qne5oXPKlOpgVDLgW+cVvmxSzsVc03c1xgwK+f/FOoxwj7ZNGI522N6g2syCyIWeo4ljENpkGTVTdTqQjQPnGipUd+ZrkIh/SXRQnzENVcDkGM8HDiIfbozGZ+r67P+GCXHpVbDiFktKOZ+PZHaK2W4C2jqP3Fqlw62jLKnFYA3/V7pQpWG1c+KbI6kVHQTbojRVl6aGCWsJbrq1jI6f/Yae/KRdNQ2zo7+NMEPsVyCLc9Xk1anLDXZxYeX30mD5IbFMZ6+Gl0VfKlHKqFvy6E9eKPAv01W0WoDqRw3Q1iBRvPtD2KljU0LrMNRJGEzXAoSSstKwOAWbN5RBQaiFtVH
 rCSvg+Hq
 5K2nOTt9Xy01al7roT/2RrP3fcDC4NjBiJy6QhKyEop4bqdFaUCIH99mIq49UEFdF1SfAAme04Vag13lDrx8LR+YuKlumD81VBGD3QMxpP2EcFBjhyUyXPjqX6n+LqS9yAs0EvVJTVDSzts9zlzY9E/AA6NzELZp2PGOOlPbH+oDS+jRaiR797NzctbgYSXc0Hs1AMP/jyD1bkED+cM0D0mazhSU+SSNTCqZ0It2d8jk7ZtJJNdINUxFdCVuwdfgK3aOotMBqD17b42VTJ3U1z3lNSBYaiaVVAgSWpkE2CcUIG3x9GTcx1OehrjkL9Ctd9Q3kbFSTngLMkyiWjf6GeKhqkMgUBAsKvj9B5Rc1lqqlaBKMqQKymiVaL92ayNiOCZLK77wANIjaSAE2iCvg4ArZsAFQOKpHYwJmWxn1envVDDw2ix+FS/QIDZhgtNz5vZ4XrUJKBmDx5vCpB+OKf7Irk1aphVTn+JvM1qLTFTTPfyQV6KIq/R+FTif9tVTirPbulchpRbYL+rn8TOSj1nO6wypR90pwH5uND8Itg8lYMmnsQ400qJjuczbWI1mSrIeU2tyimMrX0+LGb2ODWNRP+IvoD7lY7r7+GAiLqcz2+6Y9vngY7CHsoiFQh+lo53BUx+ebKRJuKCY0Xy4JmmQRDEEnb+eMw8mUX2tkIBoXmLpl2HNEQEWGIlIRmHur71DIem9V/9SbWs2zAdyJz3jzxDNEzzF6X36Ck1Cmm+GutPtARh1DX8dEdtskRv4rMaUp62SagWi5fMDIIL1wOeiiJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes a reservation loss bug in hugetlb when a failing
UFFDIO_COPY into a shared VM_NORESERVE mapping races with a concurrent
mmap(MAP_SHARED) on the same file, and adds a selftest reproducer.

Patch 1 skips the initial real folio allocation for shared VM_NORESERVE
mappings on the UFFDIO_COPY missing-page path so resv_map is not mutated
and later rolled back under fault/inode locks. Patch 2 adds
hugetlb_uffd_resv_race under selftests/mm.

Tested on aarch64 with 2 free hugepages over 200000 iterations.

tom (2):
  mm/hugetlb: fix reservation loss when UFFDIO_COPY races with mmap()
  selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test

 mm/hugetlb.c                                  |  25 +++
 tools/testing/selftests/mm/Makefile           |   1 +
 .../selftests/mm/hugetlb_uffd_resv_race.c     | 188 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   1 +
 4 files changed, 215 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

-- 
2.34.1


