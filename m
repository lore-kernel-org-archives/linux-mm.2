Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C08E3606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZXWtVHge
Received: by kanga.kvack.org (Postfix)
	id B69586B05D4; Thu, 10 Dec 2026 01:32:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3FB86B05D5; Thu, 10 Dec 2026 01:32:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7DCD6B05D6; Thu, 10 Dec 2026 01:32:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8A6316B05D4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:32:43 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 048F612064F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:32:42 +0000 (UTC)
X-FDA: 85527105006.16.F34305D
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8AF10A000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:32:38 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ZXWtVHge;
	spf=pass (imf25.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796884361;
	b=d837/HXbxBeBMtLgOEJIscOgjEzXLicx4RD9CU3aRUgBbOpYIn+yUi7QAYtmfWHv9V2QX1
	rKk7JfDu4W3qpNsYTCvjpGnIKJSPilFsOctfBojtaDmZCEMTkNy8BRTe57SaZqMhtX/Pqs
	sJ+RNsB2/Lionb9ZGMLp9MkVaRH0Jvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796884361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kYTs4cBCu/U69wSfFFkvuUdlSNGstUD/wu1jkZomCJg=;
	b=uJ2jAlbksBNub8Uh3ZgZMHo+usSSPWY/VTNm4PE2bouQYL+Hymxn8VGKHtbE5to7c4+r0X
	EHPOU5FgesovUQYbaKiFcdAWV0e4C3HhXwws4e0Gf/KkuJGo+phxFTpGrw99t4iYhcDI+d
	1hr6Lj6E9K39jYTZJL7Pe5qmCv8uDG0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ZXWtVHge;
	spf=pass (imf25.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796884351; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=kYTs4cBCu/U69wSfFFkvuUdlSNGstUD/wu1jkZomCJg=;
	b=ZXWtVHgejnNQpMiTYZlnfX97ZalsbxYgR0r5aGevZOfBmfWcBPiH7KmJG6RJYfYIjKLqepPRdAny6K+fowiI+plCHjsXw3HQV1Xnu0AeNCM/z//63BTa897Z5U9qFJC+SSh6C/kQvju2GDP0E2N99GMms3TgEM7aXOjEoc6dH98=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XGvioBD_1796884349;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGvioBD_1796884349 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:32:30 +0800
Message-ID: <48be372d-3615-4c06-8e27-984305332916@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:32:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8AF10A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: oejubzhz7phbuwk5wmsye83e3reog1bt
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796884358-573314
X-HE-Meta: U2FsdGVkX19PlvsKq0uMT+w+rSg9XBwFEe+IFFVTksNgSLvsuVZ/CyO35HdVQpMdm8d3jqi1pjQZPGfSiXLKY054Eg8B8p/+U0/9qgUSIJHuw7WoNMjAntI7U3Gt45Jyy0x8ad85R+sZU1Tui33WF/wKNDWTzJqH6O84fCPNJRY5R7IoB/ck4vPVtUmyBS+5orrtl6aIFfnb4kIxbABbfu9B0FzLif+r/p0n2pVhDkz1IKBzy9iIb81bHg9P7HHaV25oUqXiDR4DGPl8RMzWvkALNEJp3b3Y+ciHHeNUTVvnd10mJfnjVqTXXXxRo9OG+2DE9IV42jZ4zHacEOgJKuuW3C39t6lCMMLDaeLDu0fxXXqK6juYAoSjUQYY22RzX2BaalX6n56sJOmu3lNZGSRXqsm2pakM6E3OOQgpJdD+M5OB6TGSPOTB3XKkrP0SYeHYsk5C569TZm0khoE3de8q3qO/j7I1O7Yv3Ikigj14JX4BmURis5yi+xy7FtM6SW2GPzVyWZJfO4S5SAMjIaRMEOMvbsB+zAbFFOsT3HdRKNwiCI4dUJ7aj50172S59IklQOCI03rvB3n0Amh7bUSvnxx5t+LLsjpz5xCFAbANfAtuwdfpve7o/b79WO4gKxJQ/mSuHjh7eH4noBQl7JpCg70cFFMpUS+KkDsCafax+8JN77pS6BQrRS2DQxtJTvxD6wgMJJ8stjlguo/j5VoStpOzB3SQREegrXAYltxYzJB2hqJHEg8JJp7+sHNDZ5AkSuC+Aj170RO+s35ot0XA9cWKP6jWfOBhJkiiIm0i/qEPcVlII7RDonyBMnFLaa/Ey1qZi8vrqrBTTjB7oGOwbtGUrAppmWfuya3pypqZgdykE5t6MsDiGxpmuptOMMDOJOt+Gk1fWKp/ph3Go7C7epCKBhAdwGbOPmJgpmJfYmaNWzk2spCIaAxDrAm0OijatoQzcMwbN2yQ/br
 arEwgvI5
 2lv/8pS7Wbs2zgI9A9Ywb4QWbFlNEIE8BP2CKD6/Qwtnpd8OU1bH6WJW6zZmcHwGgB8tB4XGEOUpNZ+Ii6iQ2JFdrallqzgCljchhYMch4lYc2oE6US3BfHnquQ42MtlPFg8QGLJcCNzUT9p8iYuju9GQXbhUjNDnU3m1nKMZs/E2/Dg3VyNtA7zspEdlFtMWGFqz2vd78bg/VpU5L0s4Bksug/wIQkIpPvaS4eEV9hk53DZj4gx9gf9IyyJLX63Q2/GGmSdpyUV1H72Ha6aXTuXo0mctdJM8bJi2p8EFe/0eiJCh0Puoh8NfYooTMt0+/3DiwjFHuq9oRuu0TMA648atOPbBS1gBrxoArHDZaEfe6efIleBOFsgvBnbOKm7bY+tOAqcsK+VMY8dN2iuRHPwqhGZ3z0w/6dMpVQ0cv9SIR6UlmTcacsEsj1xQEDMGr7Nv7y5ouo7F5cqXu4hWFBI4an2lwi4FjhzsrzTJjTR+mawyPTIhf4onMYB9vwRw4Ab9zgjgPKMmcSw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 4:20 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
> 
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
> 
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
> 
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
> 
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

