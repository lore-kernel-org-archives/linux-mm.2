Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F38C606A329
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvfiQOOs
Received: by kanga.kvack.org (Postfix)
	id 1AD1D6B05BA; Wed,  9 Dec 2026 18:23:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 183366B05BB; Wed,  9 Dec 2026 18:23:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 071FD6B05BC; Wed,  9 Dec 2026 18:23:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D491E6B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:23:20 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 58E0CA813B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:23:20 +0000 (UTC)
X-FDA: 85526022960.23.16FFDC4
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7BC11100012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:23:18 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HvfiQOOs;
	spf=pass (imf14.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796858598;
	b=B4rdn/YjoVSMmdGzlojZDK1sEzj4HW36dHIZ5i2//j68JAL6zOLx/CiUmOlea/4E4vQYmb
	egpp5LUSZA9wEKVobkQRLddLtFNexk40Xbcl2L4yZCoD7vogCycrHONFko0Iu7HKhtYcAe
	esuGGKwmbtWnC4RMTZNOQBswH+KZ6qI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796858598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
	b=p62H0vsrcpgx2z4An7GA1yM+dXkcxNAw0pVBoZEFxm251iTRJpuvDebwbHPdigfdv8Hmys
	Z7krzrcMKkk51ouFm6AuchlSGWwoL3UT119XvryHuLyYgX8ibgTM5Y3rmSWIhN28p0yXo4
	d/42XgSv9s9XfOSgdAe4n0s7/IeD7V8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HvfiQOOs;
	spf=pass (imf14.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e403so418805d50.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858597; x=1797463397; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
        b=HvfiQOOsNR7zq6r9Iv1IIKkj7SgFDdm5tIDx7BQfKIxBPXJ2yrV+Grm2mxcIik+UEH
         keXjn433LQ74rOTAZhQchF6/p1n/sJZEUeDJLR8YoDyzKiTxpAEpJ1om9Yy0DFfiUJ+R
         SWCWJqR1/MiF2ALB93oyNmRXpb87pIDG9YNyNwS4zTMfL0xCDKoP0jKJjYypUoahxGrG
         MGCXNpeDXcf2dGaWsdSo0mrlYjpR8AMpO2D/+DsN4lctS2/arAIa/SnVZL/UOZIZRIej
         bb0etBNq/ZK3Fqyv+iGAXM+ghYYd5pqLLrO+w45pA9WKwpR/Dq8ghw1Zaf8gS5wGTpsb
         QpmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858597; x=1797463397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
        b=v4NPE5c3wIy3jsi9av+i2oZJYQIJhpmbMLafiGfOK+PI3kfv+afekrRPP30zCPifmz
         44e+ZuAxOJedPkqAeD9+wfS2t4dlIwfcdxpjAsVxZvjye8Vn3096/N5SXprpu6B+hs/R
         UXNfcTuZQi+Pzkhw1fodICPNalrVypUdIkXIj1L0UGvEciUC8/7pq/jPR+8pOZZIswSr
         DtF3um640hX6rWPGWw8jsnZW9V+IaRFS8pOXXHClE1Wn6I1XFTMgx6JwvBpu8+csw/fW
         UM6Jb2mptNSA0deOVVIjwCFt+2Ax9l1rzIRyYJ6MEPTABAz4ucvX5RDtZ3OT2bT3O157
         I1Cg==
X-Forwarded-Encrypted: i=1; AL+hErEzcyyOMgltbxX81UdQOHpuLT+hWSDH5IXeIP2DEvyqCQhi1ltwF2IHSqRrairzBMxvFu1T5f8SVw==@kvack.org
X-Gm-Message-State: APuU4Z8YFPEWfU9WL/v8YQZqWEQ8HMERxvYseqeOcOeiaW0YeEevLbcT
	WVIh1/J1RSv2vNeh/0fVQt/3X3cyVFLLyxMKQONZ/M61SWAkq2Hrmm0=
X-Gm-Gg: AZFdTZc2jt7MPph4PSOsJtUUQ4ZlIZDicgw6iYDMraqJflyOvSdj9f0V+Mt2PlPfnnQ
	ZJEmWHpQuXll1Qn0dIhmjDb1373X/4KC+EV2FN1MKkOZjHAhQOKzBIsUJnqY3bWXa98A41QiYQU
	n38N3VC2F8o+k/2vn/zIJyN5VjE/PP4xagy8TYRZ9rgSD8VsxRGg+KXk9ljuvCY80MtGgRhWV70
	OOO0Z+YNJlaXIHE34OFQX7INygEfd1v7MDUjR2y3M4VQ2guTNX2NOBIPkLb5IxUwQnAEi4Lckkg
	WIEAE7tgwb+Z15v7+jlOxqrkutVNdNm6QgoynPjygzXscWzrdEaDoS22yCoN4LJKb3nWFAwViMq
	FcJzjvLSTLTIS25hPOWbHrLXd4pXkRCBO8OCQMTHQawpTYsyCfkm8b4rwwsZdv9Z1r9a7CvpFW+
	aBLNGsDkVEAdwsKce4xkdXuYA2EAmyLmBsRoO78eC5VSE3yijbsLJhA2IrLaj6DOc8q/P/hgIId
	YJZgzGiqrV3WbhF7svmKbu8REbIItQSduUtvziD2UnX/roImOKBwpmoRzLPMWSvebyGLr/04zC6
	r5QGnOiAkoJGXhKc9yf+XhQmIhVSIHcBMtiUbmcnjfc+G/BCCXKPbb2Y/LajZ9kp8niMEQ==
X-Received: by 2002:a05:690e:bc1:b0:67d:ea17:7b19 with SMTP id 956f58d0204a3-6802dad8269mr1862522d50.33.1796858597416;
        Wed, 09 Dec 2026 15:23:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb14e8csm2034134d50.23.2026.12.09.15.23.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:23:16 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 15:23:15 -0800
Message-ID: <20261209232315.96620-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7BC11100012
X-Rspamd-Server: rspam03
X-Stat-Signature: fmn4cd5codq6hadzwta7jip3d755d7ig
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796858598-982543
X-HE-Meta: U2FsdGVkX18oUOi8TwSC2QQMaYXDy6GA5UAMF0TA+EXmXfeqrAIViuCq05F783Sqk6Ce/f+cXdWSHaRUmc82J/rRtKVy0MiZqKpJuQgtSMFCiAIE3xP7tfgyJdsqtKXn8MJfkVca8b8LlwUajpgklI1nQJiwrb538s7Ebs69WSnwuOF2tJvU4l0XEORqg5+OUKQAIBL1yXNOwDFZGUhNKG02HH0CfNinlK0ZDffmEw0Avv6rtT5IjXfbf4TONQz5rgZu3uYPV49+mkKH8l/sYR6BYO+BfRa20lllNxSfc2J18zukYla+XgeLHTUUfA4Jr9xLWSDJ3mxSXR99mwZPguRN6Da+dlW+4OtJL7gIVLGhTOV8BG9o9aQXGi/rtjki0agVTWtF+ELYAOCjSMCQiuzP7IKx/yEfWaBxPbH2rLLUcZn9GnZMzaTRaPoGVbkC4QEQVmqI/RmXAtJmOOKLjf4C8quAxmoslWBWb09fyZnUQwsgVngPLIbbwY2AFfK6ozIDUQ7OaHvaF47U2lOPS8i07e1521+Fk+2F/3fi7Y7Wp/r56iXspcOB4oc41+fsMFaA64ysoB2TPwadAtYNEr9E1RZnrKD9q0ycwNsFZYITIDDyrKMUynyWo24ZD+FSijSFSAdh9XulEX5x5jNzLS5prZEGX9n7twaBtApTbaf/YiZ6e9mXluZKJ08mBrbf/eHJubThv4R4c8gFxmGSjoPpDAULtilX3ie4YplscNRoQAZg+ukHf8bI3NiYMPLU4ClpHb6Ova0rx2YREqgU0AYZgvCfwlNazkss8CMmwLn2Swt0Fwtu5c24EsFq78wNQMMAi4rIlO/cF66dGBAOp7BJqyHIwrDSECo4StNXJqZMgi3I9ZCK7cyfAUfiaRURNjonuLS8eI7tjRFcEUR7U/6gDlok6JCz2F2K7m10vWipdEUd3f5978WY1oKQMls/F83zRbLK5n6rRrHBSV1
 l5bYhDYD
 h/3quCi8e/aEUM4x2Pd8SmfWHR3/EKQ40JZFpZnaJdMBuj4YA4IwxmbX9ViG+JVcQmHap6r911lIQuOVRe41kkkawtXeJfCZM+4qdXR2Ur7fMnI0B4MOZzCqFDJnqt859A3ijB2xqLPyOT1M8eM/7MTJImQnGSPemRDegUxQHYvHwsCK1na2DrK17u55/AU6nE1w1Tk0eAiS4ATtb4+dd99ae6LOShGqEhSQqIXvBrDlVi0NXEsPyGI7lDMSbJIUJr/+UMmylq7hL0jHNSnIwKjpEgnU4vwbi3bm84iZZUx19v89ZPGhIFU9qv9C3uyXystfdwTb0TyZ4OgbwVrnFHalwx00nrlWB9CcYWQYx9EJZdj3MrL//Ao3ez3PjIcTiuYO61iy+TlgcB3iMGhk9eK1sgPA2x4MVE8FRkTxcp7BVwUjcrPgoMkRRPuCjvWuRyTU6Gi/fg8nZF9eSd0PTLyr4etDD4PyThj9t/baqZ8lYOobq0UWigRZMOkY8cI3kuyYhd1YrdA0s1Yh4cNjc/k+6JatEvMrmQEQNlExDUdyCQDS+oAYxOIl519MhfFxg3XOyvfjHUGQyRPACEgxPo0Y9TgOaXlyOR2Q/CaAg1kNnL7iCh2NFG32TbyfpJviSCnzC7DgZ6G+SwwNJpQ1prKPt40aIo86t0KeThcsRyGros698oEBc4eZyAa0OwQoTrOFPT5lFBMWaqg6yUuMcdP3V7S5tI9eB5Z5gxHGYOBfb0ASvTXoJ+pQbqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

The fix for node_eligible_mem_bp reads correctly, and the sibling
damon_pa_phys_addr() fix is the same shape.

Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Thanks,
Ravi

