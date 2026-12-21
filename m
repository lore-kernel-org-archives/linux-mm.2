Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 408EE60726FE
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2bjlWJl
Received: by kanga.kvack.org (Postfix)
	id 47AF16B05B2; Mon, 21 Dec 2026 13:42:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42BA16B05B3; Mon, 21 Dec 2026 13:42:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3418E6B05B4; Mon, 21 Dec 2026 13:42:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A0066B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:42:45 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8C886A90DF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:42:39 +0000 (UTC)
X-FDA: 85568861238.09.83223A2
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf31.hostedemail.com (Postfix) with ESMTP id B5F8F2000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:42:37 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n2bjlWJl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797878557;
	b=m0PjxmeUOZyiP9rb9nS69K/Vn3UdPw+XvsKJW+ZZBygcIEY+cb62R/W0otsLhq3EPu3qge
	Gi7+IUK70tEgjWk24IuyPkl6KFhdT/2/zSFE9CrGYXdR+uHCZ+rWb4YLzC+aaUaYRlBiJn
	nx9s/7QpAcqqO6zIoLlaEmU5cE6FxGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797878557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
	b=Ckm4tNVj3Xw3AxuSsHQiOLaJp0q3RbKflRo7wR1lFz63h6E0U9+E1CRHm5aeXnfUpNgbOm
	s0A5u23pBggRTxWQWoeGYxT3pfv0Y2tvE+GfeYDue4CHg8Mll3sqsxkyS2nhTb4b0X+3t4
	G4DAVLz95+QZdkmS7SgsSBlrNeh81kc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n2bjlWJl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f554371927so2808545ad.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797878556; x=1798483356; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
        b=n2bjlWJl87xYicZj8MVL6+9Igloq71H+aGtVTxIw9zwHku6zbkClo1pfiSS6/R/QH7
         Tp8YNKg9WUSHr3zzJ+HlqsjAwjQJZVEbs36AB8j7ArtNNMz6MX/n6jbaCkpnfuwoF4Yr
         Nbyzxdh1POJf94Avv1onJIwymhoraf5SZx8fpAuPl/icscvG0TYF+tAe2vyYn9d+VBa4
         mxcnEOJuAx459t/UUUz4vTUIBNkucGYi1To8erppYXwXLVtBvaDEXHlKoeLMVMbWG35z
         /pcU5qrB7tqVLfy1iZZTaEMH0zYqi0Y12OrwIWoXxiAU+JUCFAQYzhwwtrG3IdOCGoqI
         3vMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878556; x=1798483356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
        b=LhV2hbqJI6OCl3FwhvWrxv7Ik4Nc6Ze85qqbbGNo/iSL/apeutctbv9TfLIiJx5aPO
         tYQkN84whyJAhURgjiRKNu8poBsXqrTOCjb6y9yVv6vUW1Wferbff0OlpOgF4e+i1jUP
         YBSEKNQLgf2a9xbiu7x96TutTUeT54FrJ0myNqeTOOCA5xDgx0ESY5PdbZv3vA8X4nfv
         mnerWE2wyi2ssFy6R3LnX3eGVZRPyFfhG70bUNr7q+vL70bivuzV9S9in/XrVpkaTIf2
         LL4J/QPn+d6qnGs74nP+7gx9lSb7WpFyF5zNN0DrjCPRCahOuUaBG0npJskzk1OmjrBX
         WTGA==
X-Forwarded-Encrypted: i=1; AL+hErFKeWBVbZq7qz9AjsNTn1DEIaA9DgFpttrwU/2vShkrofrcN5Yju68Ln7Y2bx0gkILElTnvn+388Q==@kvack.org
X-Gm-Message-State: AB4q+uHHSNGgZHhHxG0HvjOGHVu4cc9TDVZfyPkT5aeJzxDt40BuUsNh
	m72tGQJ8nQI1jjfB4a//deo68P0Y8dmfeOgiA55Aj5P8SrtSu+emlb4O
X-Gm-Gg: AZFdTZdc5sV7ekKJF8o/B1d3uwvGd9fvm19j0Ch3ykS1TZdo6bNsnjBGolWzLWf/FBK
	b8cikfN2euhmM+R1mU4Z8yGZ0bsVtDKsS7xduyD+tsnOD4uPgkvRTI7QpmmEbb0JZSORRnnDxPu
	2f3jFnilABI8oSEpQUb00foArsvBi+FRFWR5SHYpkKz0qTRUmTNoizPUbd6I3TTKE51VaJ2goer
	jIk1FAIBsiuoomMdR0atMTT+IfrcFHk8sk8A26VaikjL+/AX7lqXgCk5xshh2MlEL02Y8lfVpfa
	YP4PW3EnnylDFU9H5f6ixKzcbmXhH+4WFAP7jWPg8+6v9380AfkpBdgmPZkc7+edEtz2QMcmzXC
	cvVz7T6v9UEYHiCGTIcnf2XbOSh2tLEjxHS25BYkTdnIW/HZI6B5RRD3HATT9h/5iDs1s1zPZXU
	CGqXil0jFGrJbHfIlq8vi2cEChaAzWxlkGlrhnEUNKajNF0eXjuEO/hw/PGWcrDX7PHh5ejakFV
	IzFTRK2EpZ1rqdvegWK9ncpZupu8PHsAdjQr+IyaCU1EcDME4Pcy+qBzKU1gIqOJ7z9xOawKjMM
	MZ69ltvTizAnz56KwV4erj60iE99cY4E4pi4iuUH998BvNAW70o=
X-Received: by 2002:a17:902:da4f:b0:2e5:457d:6c20 with SMTP id d9443c01a7336-2f7659c4e00mr5417425ad.23.1797878556447;
        Mon, 21 Dec 2026 10:42:36 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm20236715ad.64.2026.12.21.10.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:42:35 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of charge_reserved_hugetlb.sh
Date: Tue, 22 Dec 2026 02:42:30 +0800
Message-ID: <20261221184230.3464143-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
References: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B5F8F2000F
X-Stat-Signature: 66pun51amfskexyafuw9hp1ssz3cagp3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797878557-903788
X-HE-Meta: U2FsdGVkX1/Sb1MzmIBM+OGf/wBHNoG6uj2yj3DBNLqTUGxirYlh5YbpNaws+cjOpOwhPu4LFccvedMtZwKwbmxvoZ+kKWQaPXuDz3nS/PMbyzVjDeDNAZ7rADMRCtvA07SRz/azjompUwIOLa2miADrteU7U6wpgI52e5zivuuTo+L4GXLLeSYO+VkKPmPQHIRo9mAHp80StriiWYS8hlbhM74ps08SoN/xHkPh1dhzumLGB4qmU5lgHlfZPrM7ru/w4fD3kyvxvRwsfQxJipzqH6416qGHoV5ysa6btSJ/i61tMyUYrumIMWE16h7aitTF75nDKQwGcgMToHrqlODnQtxoEdfjSxPT9b40XF5lXN8Nm9TiSxCdDMd82eg5HvaeOCyrN04mU0TGowJHS51zNikpqjubx4jdAWtzIOyvuAZQJ6aWldX8VZHnwFP/8boPNVpi5SpyVz60iE8TTW7D3nU1lygAIc8S61wq2/TTeZeQ5vz0ssKnpgp+LZDadRR6U6jctD/aXkUR/fmTziHAzNQXlmxk3p2kwCyKaelIsjIj0XSgyduglaDqjO+yIjGZhX7NpThFjvQsrjmlKVHY1lKCqXrT381o7r9fhTz8BuptrQxUkIqbW7Qo/4PGRZ5WtFM4xcj003pcCMcO0wbFMQ3RfDOGQnRyicqhqPw4xw0kHJkSDn9ZrE2uIu+Oc9BOdtim8OHonaWcnxTpBnn0pLRZmZEItwu/B50lFBC5w9KjmgR+pcjOM++rmTyzjf7/silCXTKBL+tcZ9jyN1VxB+ZPuHg+y9mqQduxiCcrHZcTPrAXpoF0DO5GjtpOzho/JaPh3iidrqk+ku3NhPVoj1qE0ze8MgE3ZzQiZeEAcgr6CNuLEzjOuwib9Crjg41MYreiAF/mIYv8qNJByUJmsNpktObMB5PO5d2YXk8F7SDjrGXebLxLz+o2me8xwHL35cpBaarp7XZxGc4
 sdi52RNJ
 YFgtsvYic6ZV1S1jyC46az8OXEcB2oO0CdNAxH8v9SEOHiHxePN46g6hLiksirSP8TnCxI8dlEdVl4kyXOxhLM8PMUQw4rHbq/tlg9q0KMLC6JWK8Sti2U/9RwsBxVbVsPaC4NiZFg4nK6Y4WMVFWcrVnjDS3KPyeHBXND0nZdw2by1gDToIBNY9/Ix4OPNvwDNFQH90hThL+KHAYlCRZTZDrhZpjBUVe8XiCMGbS3hCRFUf+v8d1KKKKmyJWZBdtpANYBT/ym8AQyRUIJD72OoMhjVYtLbFo02LtA10bUUP29J6AgdS3Cr4HqqusmIULPIAGp25fe7JwlbYnBJ0qgQOKlqWDICs/RS5XQ3NsZAiALptiijEF+Ip+4Wp+h1H3GYlY20KhFxTQGOxymk4YNihwC5BIrznfsXswiIgqNRxgrHRsJhiQJqfZ/lD/4a30mym+podD0+/tl3VhJLo8G/B4yyc1dPB57yW9P9nH925oXMSabiHvuP444Wr0uyCFUcNzzJh0xapob6FVLAVWlbj6Ei3zhKBT3vADxHNyHo+aXaduY04+/HlSwHaTLuiY9WsSMHferHMg0RXj35k9tporVyv9aJ/2v1VGhGnb+LEwsBnr2hK97KaQduSLynj09i9ge3jdXn0jrIoirOTFctV5bZ0fV3J1iIAg9tLqGY4eZjWWrCG/zRHxkFvuxlcujRPpJJZfYvwpsuE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

On Mon, Dec 21, 2026 at 09:23:42AM -0800, Andrew Morton wrote:
> I've having trouble parsing Kurt's timing data but it looks like the
> new version only takes 1-3 seconds.

Sorry for the unclear numbers.  What run_vmtests.sh invokes
("./hugetlb_cgroup -cgroup-v2", 2 MB pages) takes about 0.6 s.  Running
both cgroup v2 and v1, which is the default with no options, takes about
1.2 s.

I'll also take some time to go through the sashiko-bot review comments,
and follow up once I've evaluated them, along with any further review
feedback.

Thanks,
Kurt

