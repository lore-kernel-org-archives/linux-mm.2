Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CD21606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RCVsJ7kF
Received: by kanga.kvack.org (Postfix)
	id DD3F16B00EF; Wed, 16 Dec 2026 17:42:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D84B46B05B1; Wed, 16 Dec 2026 17:42:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9A546B05B2; Wed, 16 Dec 2026 17:42:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3D3366B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:42:26 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 671FBA0140
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:42:26 +0000 (UTC)
X-FDA: 85551321492.20.1CF71A7
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7B2D180017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:42:24 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=RCVsJ7kF;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797460944;
	b=0EGrr8rV4txFyXTT4x2V/o/oYBxJ6odUzwRm6L6wozR0tImwwPZw5lfuKqnJYo3Vbk0Xsd
	JmTPHXHdHYIYtHlixyK0CrvGxuvnv7Dz8e7guQF1XyAeg+OtyOSa0geucv+Tiq+UL6YE4o
	3GV6tLqo42KU5AJhPjtJeH3Gj712l2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797460944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K5AceZ76mZCehsUxvPhlVHmFKF6NC9si/vmsn5FxK5Q=;
	b=l2p1b8hsOf41cic1TbmZHEDJh7cDUzsKchKJEeCtHtm3JGBR3qMaBwQbK3aTglBMIoJvzd
	wbAct8SI1N+zcqntxHLjZc70JPp5pOTMABddRM1pYCc6EdY1SewktDVBWK5T8aTOmQUBGt
	585KDdslATcaCVq+wZo+tC2JCQHA9UY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=RCVsJ7kF;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94960131b30so17552085a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797460943; x=1798065743; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K5AceZ76mZCehsUxvPhlVHmFKF6NC9si/vmsn5FxK5Q=;
        b=RCVsJ7kFV9AJdyRwNNjw+zesJX/6PtQLF+s013uxpsKOXcEcdOdI/k32K67IvqG93Q
         tPg17gv4eS7T7QEfgHAIW35mTCPUmGSBwpZ+SQ4o3s3M6dr1U0Y0ZDB8h0YClHJtpskg
         AZqWtvGUyt4NlCgdYJm2FeW607y6nTFNhCUzyZAnb4L66e4EvPLw57Ebuwjo/6OzLWKB
         ncBa4hYA5rQi/Ulm9fyK6rZ07pIk/hVe8R1O51NXXlKfJy16FY7HoxYZa00T4jExIBhs
         tly7kmhnEsPNFILpvy1QHHY0InJzTfwznjcYkg2DC95OQNK/GCpfjDA7YctqlMOnyqb6
         +XiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460943; x=1798065743;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K5AceZ76mZCehsUxvPhlVHmFKF6NC9si/vmsn5FxK5Q=;
        b=fZ77JX1vko7lp8gRrIgTPu1T92MNE+5ofOvD+n9det0lY/6suv23DQcbqFPmOTYhKJ
         /oMCFpdyIEb4Fl57rxE4zx1uVOXKxEToThCcBg7Kb4Hl1/1jhSPGGo15j58fDDgBJCMn
         J2ohALlU8/iRilORtTBB7GhBqKELb/l3t5tvUrEiVuvJWEeIIM13ykhExogoSLF5U0kq
         eRWyyr001b5PQvpJA6/KbLMUE1KQfHE/ZHBuKiwAMc3V57lz4o6VdoZ/OSU5kbiYQG2f
         YAhcwP7xrhKEhWeF0TqheBN0AaSs/cRh1Gjv0+pHjb9oaIu6n/QVIgH6Lg4vy03bWqcx
         t0DA==
X-Forwarded-Encrypted: i=1; AL+hErG84iaKxfMYSXD51HRkpxQTNRthEuVnbhrZzgeHQ3/YRwhd9NdJuR+WjjZvV3nBYSfgFwRYgpkW3A==@kvack.org
X-Gm-Message-State: AB4q+uFOmfCVNaFBj+Kt9MzCcGPU6Zwd35DBRqniMHB7PnVM/1Z7AUJW
	ndiEwd3kxXo8vdy8GohVzcNUmcFPdjNWDKBpVq2VJZdWCARw/QG8skhbWPInK5EeyiQ=
X-Gm-Gg: AZFdTZfkDrCsA/Y+xKj/GmpMAehAEYHvdqvhvm/7nreBZoqAw98A9eyJAfkXKI7T4uf
	yEXuqE6rME/75JJDI5lC71gKCh1kR8hd0OpZlmmC8a8Oj4kB0vMOU3aLCs7CmjEKOVNgZPzjJ7Z
	xKXplnBx5QiXS2UFgpyxMsOLT9i/cz+v+NiQdE0ZpfEN/xEWZXXmhfsj6BcUY1IyW6pO7jNKxc2
	M7UkzwtZ3chvy1obUG540ZKW3s0ulERH3sRtX5PNrR4nZqsvxMhNqw2UFcb3byw+FS6g0rXB+d0
	VrF2stW/Fdgo5BJHM7y0AZ7Gq2+JL81/RfwBJZfrC7HBnbyr0lUHSSMN0JrMwuz8UXhNzW0cZTz
	JMb//15Mtp9Ybj/jiRGC3g6oMU4DqjBLI3I8PRH8JIMA5x7mc6+fIz3989OhUsYfs+BLIjljXhR
	LrG9Dt9KIvG+sMMd3hnOj5TyKGKVTZbl1N5f3xyD26nEHEvvc6SILwibMp0E4OueM1G6ghs10JY
	PX/1iODii9EA6UTvW5mTUhR/ChX6AXoRRZKJR/etPfw16UWWhIyhYMfYM3MooMPacvjcQyFs4pf
	LcGyYhT2CvGmKgXTldUnY3AX1RrLP60BqO3ny7hB26lE8RZIiYChSEvXr9Bhvv/PeqkKwKdzYgj
	Wages/+/CVzqcsW/y9uMMtysQmqc=
X-Received: by 2002:a05:620a:f14:b0:94c:8f72:5c47 with SMTP id af79cd13be357-94d7fe4f396mr742864385a.13.1797460943557;
        Wed, 16 Dec 2026 14:42:23 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm73356685a.0.2026.12.16.14.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:42:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal
 signal
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
Date: Wed, 16 Dec 2026 17:42:22 -0500
Message-Id: <179746094236.2840938.10044034803744584596.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: eiapuekfsmnp1dxce49odk7qhjwgcfym
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7B2D180017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797460944-665167
X-HE-Meta: U2FsdGVkX1+qlOT9T4kwtfOZOXbSuOXm/sz4tTv9uxoaSLTCXuX0BMc52h8NuCJ8GQFVfNpbvjcPO69u4UhGZbqd+wXmNH+zhv3DRygdFeURpcq5evykguicGPv/OK03aUO6j0mC9H49kBRl33JW6nqn19XH7W1DBWnaCvg77Y8EAcVOs3TqaoN7CpBpIG/JY7+2yaS9J+I/t3GIhSvrkvho7j6ZjVsF9O97TXxNMIj99S1nBQYYHE1J5zDj+NXurVCcu3v0LQOQNp8eyevP1udVzLcxTuJxG900/siZebJrLN5lefjGfpjTnDvHvP9QhSHqMSn32JDCJP7evatoFUkUgBjMuVnok/DnZ8nAERBh5BptJr/y71BKJr28hlBniUow/M8XyVc/ROjBKATRjV5Jc0gEm/rAxJ/3V0lqytwdRzHZuij38Sdd6BNpus6sAklzTYPEzcZxHfApu9WT5Xe2+ZH0VEPxHGHFypwUYmLOPdtCztslIx8kVsLQkiEuD6L/SHz1bq0U3iK+fOiK8BhCVSwDV14+nSVVcJaoMT8W/ESjFvQ01nbtP2auLECFcmsMnlXck2hTzpazitmbb/qhN/AIgqMbCLhP+WhrbbT3okP/PLvNMq/A265hxHQ3mCMhI9zzVmUL/IyM9i8FDO2qlAxADNl+Hr5tFXDj3bMnOeZuk/aIwowaRGPHFF3ootl7P35hi0xg2J18wx3EAkm82UukppIMyJfmAqwE3va1IDf8n7779IycYdmggYrwXvXizbpM1DITKRw2cAVJIPCYTK9OPqsSH+p8nxGcXtAXkRHlm4wlfG3NEjCVrWII1D/hymxEViLxRsThWx3RvQIliVROey6C1pvtFrFxx3bRYLxI3VcX9QT2x9ILK55GUg6EmSd8blbUtd/kZWAzmSyDke5jD/4OlZgorfmoJJ+jweXa/M4PZxEu1lArmKoLjPY5DRlqrm0PG+Eid68
 AmoMkwCx
 b28eCwojvejRuy6hmZUKrlN0S+p0T9ls6J0oWTIFEFdIrqSqeB+NwHlGar+fLCjJXWSaTw4xOIQnjMf28kYtb4JPXs7KqN9C2gLA9fbOpp8CeuPNDJq2Y//lPBOjpY7PHKOgY+fSUYQZaWX1uPxO4J/Vf6Hzy3/xIWeiJnUnl9rEhhe4kX2RkWNaM+PdA3NNaP4CFGX8HDEfgGcPl7ikEspVkpNuTA0wUL7CMJF0Ei7oeVuNw6oEnJqndYjqSRmvDRdeQmxQLqSAS5zX56FumISgftcXYIGj+QcmJqI3QlV7GBn9aBqMgr4F+3F66P3RmbtLe9W3ZkVQXppMc5DWpqi9aIh5UGjtR9JWUqIZ7ZWJRbXwyvWXWAadLab2g9UmoYvLw0WZyQZfwXhcB+isjWMTp52yLD9EgP8FbtacWtYAgyTrtHJZfm7pMTyMim1zd+C0WVMU/6Yesxrf+83Dtwg4fzXa7SQMgrxmL20Y/9+iCoKdnIDe5XGt/wKcnn6s0rf0gH5ARNflAKN+HdThoQgdEnGJ5kHgEFEPA8NBZMwMdXFRiFzKnrRp67V8/XjSwS34z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 17:52 +0000, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> madvise_guard_install() walks its whole range in one go, allocating a
> PTE table for every empty PMD entry, and nothing in the walk checks for
> a signal. A killed task therefore populates page tables for the entire
> range before it can exit.
> 
> Bail out of the walk at each PMD entry if a fatal signal is pending.
> 
> Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: trim commit message ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

