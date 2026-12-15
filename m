Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 278DF606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 00:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bJQJXlLz
Received: by kanga.kvack.org (Postfix)
	id D40A36B05B6; Mon, 14 Dec 2026 19:54:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF1D26B05B7; Mon, 14 Dec 2026 19:54:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF92F6B05B8; Mon, 14 Dec 2026 19:54:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8FBCC6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:54:53 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF4E614055E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:54:52 +0000 (UTC)
X-FDA: 85544397624.09.E5177EC
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	by imf22.hostedemail.com (Postfix) with ESMTP id 11374C000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:54:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=bJQJXlLz;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797296091;
	b=jMA1+iQAF2Hj8f2W+ZSq4+X9cu84HQb+BaYS2IMN0vay4CEBDN9VnyAqQK2T9n8DDeaW0R
	ZXW4mpU1WYMWTQrfYGeX70PIndwI2tuNzReVNxtmWftRjQUlgehS+QyTzRYg1NQYEL6GFp
	NZFm6JI448JEpjXX6rtp+89zxRReB38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797296091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7eXyYIjAr5LMyTfQZWLnVDnW1J0WVp2HitFuHUul9n8=;
	b=VjPGTi/R3PZRxkfFOiDykJ6TKXUM42p01iIOjs2P+Z6BgtZ/m089Z3kQ4GQ2+JYo1O5RH6
	peBgXpFuHAZ6VzwfKWPpGU1gxdGn2/ailjG0whQXBjoeX49OhpSJfn3zyGjVHNU89PBVe+
	MXVh7AMAL8UVhP0lvXmsdbx6l8Mciow=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=bJQJXlLz;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94cae523e11so20620185a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797296090; x=1797900890; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7eXyYIjAr5LMyTfQZWLnVDnW1J0WVp2HitFuHUul9n8=;
        b=bJQJXlLzNKkG3VlK1exlW+NfYaqQIEylDQybkITJWlgqHAKP1tlF/D+mBAKxqHw2PS
         aFvfY5SVPC0GkaUfTCuYclaWtuU9xX8qIocSJ7V/BYZecbK+vqDnJZKYjqVkJDAx5Abv
         c5CKtwOm8Y4ak0Pq/ebGNQdTXx7JyHykadLhk4KnNP9pIamzuoliidHg13Uf39qPeDeH
         HWNQvtFfperacrmCeRXuGp/vgtixz0IoUVOzLhlJuOV2ix7YZM4SUbT8gxDlVBRchIoV
         keGOcWSucrK/BFtDvVBym4Y+LdqD8FyIq2KpzIGQg04SmPvHVezvEKILgBQv5akCRqmi
         75Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296090; x=1797900890;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eXyYIjAr5LMyTfQZWLnVDnW1J0WVp2HitFuHUul9n8=;
        b=IdSK4kCJTwVOlZgq2fRHcMPmLZZXd4CHyYUAetjgMlL0kHa4gFxg5gD1t9wKPWN/KS
         WDp5w3kfr/j9n97PlrXHasfveLMu3mvLa+AOddBBSr1XPIPglcHF0gB1GTN99JSChu9l
         yEISajaTONEFobwAvh/lwshWhIxC8eL56ryX/dSdUG0cueciHBfgQRCIGo9YkX/zozZ6
         13n8/O5e7QvIHevuziT9rgHYwgpucIcr5/aFH29JWrhVxsh/VVAjHG5v/mK/MKIZIJ2n
         /+FfXXTZaALjsgGQe9qt5HncRqKCEOh9XbHG8/pFb4cNmIRtM1Hg3FqDr9tsqjTlFPBB
         qHNg==
X-Forwarded-Encrypted: i=1; AL+hErEioHZy9tNtLN2HOD5vRvCy8qn7GLU5tq/pHCegVaH2coBtEb1I/oed80mwlASR+h76RtYrZywCXg==@kvack.org
X-Gm-Message-State: APuU4Z892ZblZFKcV/Z2b0JBHQLIfCGSPLt36p+kD2RgcpnaWVsS3xAU
	Gjf4GLips5cZ41f6hpXf5QEE8hMZUhQeTt5CaKji7gerZtJagZOjlO8c09cEcr4/hZE=
X-Gm-Gg: AZFdTZdI2/Rv2dEMYuQ0xN9DF+yJ6ep+dNSq8EY6iJ1MXPc5zQsimzmYxBlEvFClTxs
	njc4/wNOUsRBaJlgfmayEz3QdXgGmz2F49m86yYkND1oI+kcO3tMr5j4HWtdyT9ABoYR/eFcjks
	aLmqtAVTxnXb/IJb02RnbNwKxlfJ/bMULTm+5tiZqY9RWou5LrtchB7UT9Sfz0q+NVfUOyIhMw1
	THbMC8sVFPixqf41wtJxuy2TWPJcYfP1IglUmv2CSQWMQAvNTJZgdCPPE//nNphQX/wLz17/CYR
	euFTDeg5G8A4hDJZmeJMPr9f6lfn2Y8egbwA2sseKcLTpuzdcE3uHs4QeL1b8dzyYYD6abmU4tO
	hRwn2fSc1vcwgCE0hhLsHxIiO1sudZ9LF6oKHxR6Pa3i6ns61RcxVL54fveZJEtQz+pBPC/rk/8
	nIbe+9au2HFSxAFB4RGW0XHoKKkOkyomojUJh1AufVcB3A8fPwYC2mpHzOw6KezzXekn2LPTMbF
	p2ETvbm7YeWO+k55HbSCagsoA2iCQh50688t1WRYgiaClDsRdweu2JOxm5siLK0Y2UN2o6wgJgf
	v3bGx7vUWWJ1a4NPi+N6oC+GaEDpjTsOsRVmFgqzsQPBwOovNLTNZbzgFrz6Pouceg9l0JK5pNa
	9zs7ozA==
X-Received: by 2002:a05:620a:4553:b0:949:7b40:5678 with SMTP id af79cd13be357-94b002fd561mr1604915185a.53.1797296090276;
        Mon, 14 Dec 2026 16:54:50 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad757aa1sm49833385a.27.2026.12.14.16.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:54:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM
 contributors
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Breno Leitao <leitao@debian.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Christoph Lameter <cl@gentwo.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Dennis Zhou <dennis@kernel.org>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Hugh Dickins <hughd@google.com>, Hui Zhu <zhuhui@kylinos.cn>, 
 Ingo Molnar <mingo@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Josef Bacik <josef@toxicpanda.com>, Kairui Song <kasong@tencent.com>, 
 Luiz Capitulino <luiz.capitulino@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Oscar Salvador <osalvador@suse.de>, Pedro Falcato <pfalcato@suse.de>, 
 Peter Zijlstra <peterz@infradead.org>, Rik van Riel <riel@surriel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Wei Yang <richard.weiyang@gmail.com>, Zi Yan <ziy@nvidia.com>, 
 Pasha Tatashin <tatashin@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Dave Hansen <daveh@kernel.org>
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
Date: Mon, 14 Dec 2026 19:54:48 -0500
Message-Id: <179729608880.3801479.2711097374050691682.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 11374C000B
X-Rspam-User:
X-Stat-Signature: z4cw8op9jahowgdmyyp9ukoqz4ttdcgw
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797296090-849801
X-HE-Meta: U2FsdGVkX1+iXCiUHQCvFAOgNKttQn/VADq77q9LiJWVFnroR12f7S0Gp549W+1SJb+9USQtE55LaG36RJupzan/oD/VZ7wZbu9FtjoM8tNbI/he9s9GtMpN+8dDN/71z9Gg5hrM9lFEsmm5cBk4F4KoOqJz5goLzTnNjn7c8Ce49d1ynXGJUXLE8Cq2/sO1bTUUt4KUvr7Wlf7kt2ykbaFw4OQ3OjtDtB4V2856sV+LFqkjm8l3NdRyjPQqA5fT/0PpjCfFfq1olKpnf7lcbGl5qaFWOJYafmKwoebZL0R39gn7yu1MKg94zaP+WoROzpYurF7Yzrsldtdb8TCUjrneblqODjNgkVFoBFDUqFim2sK5h4p+U5nQaUvCtrk23KlQjUJrRr/GwOleNKmM+5Xj4YpB6T8pIVNw6lfGoyRR54NwbBp0fd5QIN5cEK7zN9nDtVcbX2g8preqsvGh2U2dDfttWp9LtMmaVbExNgXBnEcvXA3v5RFh1ZA+Y+AEbdSrhJFiuC4L99FyPOI/NU2N3CFsmKPJyrVABzlsGzdtSJhl4eWP/JkjkDxtmIN/U75nLTSVeJcyiwT/Sllv2NgEbUZ008E06+1oI8WFzPZiVS7diGx+otSmbmDxWuGJbWF/uzW3ZOQVtbgWOykkqFuseupK/pwGzWys96NqcoqFY+AFllT6/Sqb7b7NMA3zI2FotPcr4eutqq69Qes0BTG88Rs0ailfK9pal4GZUBY02xs6inMloCkoei1jBJKkLN5cymJykqX82A1yEgWTrwoPM8JtohFYKRD4MXHxIxZurr9Xjtl/48mp3XUXhNIxG7BDLblW+pHGI4LnOsAQOiJ3YxQ+04UenCXiQzatijFu0EQuwr3ld2ag1A+FwKVv4W724VahDym30n1dNb1wRFg4SHpbE61vRyP9WUBcVBBhLVoSOcoeNM6i5PIwi3nClyX2YtSG3NJMHhpVPvw
 y57YXTsE
 7nJKOCSSWkkZHx+TOnBbOJQOz54LMgUqCVp28IQAcG6d7XDThmZAUxQXVCrWrWWS2nhtuj+HN20LHRjT8Dp+ibprb6bs3MF2RJQk3bxA9bfK71P5qO3cKAMS+qOnxP5KEuhl7sM08X/7wtCjkYRPaN/skH6fPBm6SOaje6NcW476f6pTvmB7P0U6/8iABisT/xmNfywhfH03rTDjmZzWIUpfxYrQjENnsoRjl1FFAjuLq1Y1I5wTjWeE06cAQPoLJmF+apBNaPOyxM0UiG2MmhLCcYjxLSxP2ApF+fKk40CzkP5vcwmb5YFDZ5VRrr63FHy6Zo3fTlMoZcMk24x7lF3sDWKmfruDKmQpkSRRMHIPEEL6hLHf01S7ggJUrZc9xNQw6Ftge/TDmz5QdYjqKZhj2+zVRB7BXSjmJ/D9aj+VrDDKRbtb7MkLFnLZQWm9BNUZlo5xLUmUB1Bytd0iBLJTpuFePbZyRB8qWxvCctF6MxsdlZ8lucZ9Sx/fVnCpWRITUMObodVbnVjVW+kn7ntmRQVzg6ybF9QR9dq5zh4w2+GeUh9h/K5rMkG5r1fS21a7no47wXmMz6eUJcYwERjinXnP8tVBhrD2CiUZDobZi7DZxWPoH8n0PTiqXTC+ISydSiqWEmTzxoTudLkcnfE0QEEoD9bphsFcr+s1NIlyNZSWfClzJlJRf1c2j941JRRBB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-12 18:47 +0100, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
> 
> This seems to be especially relevant when fixing decade old bugs ;)
> 
> So let's try to improve things and add some more translations.
> 
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
> 
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

