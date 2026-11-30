Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CA19606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 20:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4x28lYh
Received: by kanga.kvack.org (Postfix)
	id 7C7866B05B3; Mon, 30 Nov 2026 15:02:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 778176B05B6; Mon, 30 Nov 2026 15:02:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 640A36B05B7; Mon, 30 Nov 2026 15:02:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 43CE56B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:02:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D5CF540BFB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:02:34 +0000 (UTC)
X-FDA: 85492857828.21.1064266
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	by imf15.hostedemail.com (Postfix) with ESMTP id C2E0EA001D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:02:32 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=b4x28lYh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796068952;
	b=eD+AAr7H3U8B4YCsaHjfIOavdyDsUaETqk/miK3CEggwpn9G0SSoRWzg+eKiB/Mgv3AASm
	2iN2vgoEh8RBkkOcvnCS5pE7frjA4c5E9fKUFSnhU0Rc/dhAPtcTemyzM4PsQSz564qJfS
	1G6tOwQLGkSb9mwLRdAbgnySO2M1B/0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796068952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d4PBCHGxTXE2Ghs1Z5kZGTSVr0KYbC4Mu74desEcwCs=;
	b=CJqW1jKnJUNHxsJRrjBCelRolkUxyhklPykLZIomqUxNicfTRGgoN08zDn/QALUB0PKNSJ
	iW17QhtZeTyHWJMjRW6JD+PbCO2z/uJoFswUoP4XXeCv/qrrqFo+TMNCcsN/m5G0hAb1CY
	n9bR6gSb6RZJJFLOFNYOG1ALZLdmn1Q=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=b4x28lYh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b2fc584e77so18404847b3.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068952; x=1796673752; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d4PBCHGxTXE2Ghs1Z5kZGTSVr0KYbC4Mu74desEcwCs=;
        b=b4x28lYhnUTKIWhuDTgD0HjHAZFJ3QO08jZjnLzZ3n+Or2xzfKUawFvoaDQnAt8oL8
         Y9rusi3WN1Ft7F1FZ2GRw5ysp89HVZLQvoD/bM7Civo2xIEqNbgCNTDOtmrXFbW4SByc
         myo6lTZ7QUuzNPc8TnK5erq2c+PGQwwy4z9OpYeVxfDAsVpoVtWeER/Q9fYMHk+FjRAR
         JPQvLfiT+YAxLHtZUTGnos83XHqFS9XMyMpiL7SN6yVurthpq+jt0zXO+k4EDCVvaDNQ
         k6VBP37CG9DpJ/I0V9oNFTDyQIRCWTWqlSZPKRVlRiz2Z3abet1dcyL4uYf9gEAgXBhT
         r7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068952; x=1796673752;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4PBCHGxTXE2Ghs1Z5kZGTSVr0KYbC4Mu74desEcwCs=;
        b=J0IaHKrsQh3dK24lYprvM2zakySHHqfWeZM8TKvEDwnCs+c+cf1dwBvBVTW3rSFob0
         +TRtxj58BttKBQ8gucGLWRijPA5ZcZn/HwxOItoKdjlABD9Y2jxcEg311bcHzanhKl2N
         pmJzvBGobS0U16ptG505R7hiS4UpQhXAWgFNeE9pTFuyo9AAwswevFh2KqgjP8wPaxSj
         Gmnw2TMO1vJ2QkhyXudXoe+CVxaE/qdDnaX4bypokGqgceBvKsq7Ag3CiyyBnarTgUrV
         oPF6tRAjsy6x4+/GhYLtTP3kElaKrq/7xJRkC0jQbFno8q4QLAeI3FU3KE1ibQT+A5xU
         BeSw==
X-Forwarded-Encrypted: i=1; AL+hErGLWbkOLP8ugCd5qdk6fMLotcq4yIWcn9aZsXAzuhvlPmyxxx4tSGFLX3fgLmuDXF/c80OZdHCPJA==@kvack.org
X-Gm-Message-State: APuU4Z8+3RvBgu/DP6AQ0HraSddnZLJFhlbxjWOcpQG8JwBgrjH/L/d+
	yiiudVTS2eMtlb48DDiGQKSo42g1TI/RJrPItuaLN3LWldS0JMDod+c=
X-Gm-Gg: AZFdTZf8WDowfcU/enhqY5tR2MIQm89bGjSfWhmtigTr2hhcpz+RcJNIBXqQzd3UkvA
	L7zsGK6YmUmQkT7K7QH1b/XCqKFhESEGg2F3dcf0KBQlgKQIBGDdwuAgs8BAClUcGxi42V1QrU0
	MFpVXa1IxilyN8qO7bXupVdlEe7CCmiuQuQABpQ6EOs1cT40Gnvkt7xW7NHG8+4MAmLROZ9skeA
	tHMTXgbGTu74LbJXPtIdCy2uRi2RcLGK9q/71KVV+8B/slFu6jN9L4pAyOrX6ASI4vUz7g2w0Bv
	CPFl4PkTdt0CGAU/FxRNx8itV8zGeohFrRSCEB56QUUSYj69hH6xT3QilCsJ56RDOxxjQnKRrrR
	eRBwzk2A9cZ7hUagwnn95kH4JiR0ofb/3XOGf9X5EbEwjMUz8nl0XgdTmNRGNgruQmo47+9+gVv
	739lEfK6rU5kiwaVbTETRUPVNXdBbP0J6ciS9VM8rCS/nt5BxLcDUcKQ/5Hh57+9dJ5cEWE4Daz
	2hkmk/o/6eIMey3ax9V1nd2BNSKCQF70m4kl1VnWdmuVXI/pNTQiXausqOYYhvc9AX95SbRpRVg
	VbsUsuX+s0kJh/yYNreqqGzwWMm1u4PZVOjCGd5KqQ/aNv3Cud7zBoaxpkBZLcFEffxcthWH/bp
	UyfJ8JDNjaoPVI0Ik
X-Received: by 2002:a05:690c:6a89:b0:8b4:e2dc:3f13 with SMTP id 00721157ae682-8b52043ba00mr128370737b3.30.1796068951771;
        Mon, 30 Nov 2026 12:02:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:df8:9709:d11b:8e64])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520330e86sm135786677b3.38.2026.11.30.12.02.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 12:02:31 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Shivank Garg <shivankg@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>,
	Lance Yang <lance.yang@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Bharata B Rao <bharata@amd.com>,
	David Rientjes <rientjes@google.com>,
	Dev Jain <dev.jain@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Miaohe Lin <linmiaohe@huawei.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] mm/rmap: batch the unmap of large folios during migration
Date: Mon, 30 Nov 2026 12:02:27 -0800
Message-ID: <20261130200227.82773-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: f3tzfzfrzg18of8bgtgafj4nu75ybfrd
X-Rspamd-Queue-Id: C2E0EA001D
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796068952-434372
X-HE-Meta: U2FsdGVkX19Ik8h2BisKmLy2a19INX3qx7sIS/3k3aYUU6M+RkBVcmM71tiD1K+1JzIc7UuJ3wve5ylQ2yQf0NTNY18AbP3UeRbgOv18XtnVuRrW3fbEpyEjrl9BMR0lYe9nKTzuJaFfPU3K5vqQN7kRp2K58DTYCL2ZICA+t0CdFk41xSgOqplbD3X0Z3mOU1CrvJBT3iy1rDkaEkyOzP8OUFWgO1VMJ5q6aZYsgLZlev/wh7ljELfI2ixVwLr7JGmSYd6n4yI5YHYN1ry/9bqde5TbVsbqToy1xB0CCN7Bj5cPH47zvJ9TCmvFCEpsZMFi1gRjKwqRIZpIlHVbPg+Pd+n4YtlD4BcXQyScmUx/UBBvnPqHIs67cDWjdt1wznghwzlFsJj3YJ+OI3yikXidxt6pJpKC3fXgg9QjbVnD1ne4z031qLQzOOP2rRGPWDVbOQUYxjqOly0546aKQ6HMxKxb1amff8k144yX6O14oIkE629TK/+1T76JkAfVZamNqsPDYJ1cFiJLLRYUrjIB+8NAujdMupqz4U8rbdM/dFwnAVIufnI+4Hg2TzUjv3ooCVT0cYDbjplWrApvH5NK/MPp0XO8QY7S28c+NAq7oXT5L2b98kfHs1K7vTGJG5Jeaw3mu9DmnOJPZgPUSzugNfhDsaItk7FefRXBdjmHpmHnGnLSc4ffLBdGKnZXfEiqR5tVSaxpVJBK8NteTI7ES3UmQaS/Cz5qFwXucTZHSIY5gcv1B5bJER9i0M1LV6MUHi5xRyTrAaUKQnxVFbUnjz5jbGjitUmCnUAbUQ3mfHo0MzIjTREh1HcMNXYZYH2Z3Ppn7Y4ag7vXd/I9i6DCnKQ14sC57kl7e1N/hbkt77kJikyDT2989eEP6CtbGmxcWjEiv5oZdK8E1AsrP3bwr21B51vYhtK2WzfycVaMzUlzTM6hBb1o/+Eh+ErT1V+3CZXquPBughoG7mY
 +bA8aPlI
 8WwaoUdQnAqWkIkU5IlJM+mkzyph9vsjkiDMGCl+Mr7oQCpW4INqOfk1o+/E/BqkVgR6bebbRdosSONGOyKpd9m489YYCU2KASbL24x6Lw25wiaTyzHpGNOraJ8bvxt4p901PFSH5kweTiDrT5LfnweVvhh2+6/wfOQzPRxUCf40rZhFEP149O5D+shP8Nj3d+a07huVujShV4uWZJGWyS18zz0mgGLTn60lPqVAszW1PfknQtEilBGJm+06zhoyfzrodVQpDKMAtChEoXjxAKe5AADpNGo+FnHAwY76Sv7yJnngjcLm7hEwlLmh19xTf8r3mJcM39AAtlM7FHilSbRrSl/dZCxJ8t6Tz5InaXUnupihwMFiy8sjczFa8meI+0421/y2DYxTjmM9BnLI9pIfAq2fVDC2xGBkrXacRqVBptqWukcdXKCLf2AtCx6v/6DIgoGwXTGuZVRpd30WR5HwS0cs5b41pnHyWB2XJSj1bNYIbzYl6FmQ8tRkf48Ap9vW9BUv1SI1JUp9pAwp/7XQK7KVRhn3luKcuEGjt7krSIBiSAIExiHATtLUvozL+nHu8EM+Lro+cal0kjGcF9XIaX7cvh37JpVgKRebz6mA5RSy3gREbyZD2RsPNxL/gn7k9eIjBOS1azpsSj//NP4A9EnnKvSb6GnjlLkTvEIgzkvPBPUnjFEdiELcwc3Jin/1GOjAPJypZ7NZx+HnIknZCmy3n9/uzOf8eaux321Cr8Fd9WFjT35c2IlCq3d82QvnC26KikOE9dY4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 09:53:00 +0000, Shivank Garg wrote:
> This series lets try_to_migrate_one() convert a batch of consecutive PTEs
> that map the same large folio in one go, mirroring what
> try_to_unmap_one() already does, with some refactoring on the way.

Hi Shivank,

I tested v3 on an AMD EPYC system, migrating between DRAM and CXL
memory. The gains have the shape of your Zen5 table.

How I tested
------------
- An AMD EPYC system with DRAM and a CXL Type 3 memory expander,
  booted with mitigations=off as in your runs.
- Base kernel: your base, mm-core for-next 518cbccb58e4 with Dev's
  v5 [1]. Each result compares it without and with v3.
- move_pages() of 1 GiB of anonymous memory, one mTHP size at a time,
  between DRAM and CXL in both directions.
- GB/s = 1 GiB / wall time of the move_pages() call. Every word is
  checked after each move.

What I saw
----------
On the base kernel:

  folio | without v3 | with v3    | gain    | try_to_migrate() ms
  ------+------------+------------+---------+--------------------
  4K    | 4.77 GB/s  | 4.81 GB/s  | +0.9 %  | 42.5 -> 41.6
  16K   | 7.28 GB/s  | 8.36 GB/s  | +14.8 % | 35.2 -> 19.4
  64K   | 9.18 GB/s  | 11.18 GB/s | +21.9 % | 34.4 -> 15.3
  256K  | 9.66 GB/s  | 13.22 GB/s | +36.9 % | 36.1 -> 6.4
  1M    | 10.15 GB/s | 13.54 GB/s | +33.5 % | 32.9 -> 6.0
  2M    | 17.61 GB/s | 17.30 GB/s | -1.7 %  | 0.33 -> 0.32

- try_to_migrate() time drops the same way as in your profile.
- 2M is PMD-mapped and unchanged within noise.

With the copy offloaded to DMA, the batching matters more, as your v2
cover expected. For this I used an offload kernel: the base kernel
plus your offload series v6, with dcbm holding its DMA channels while
offloading is enabled (results in [2], code in [3]), on an AMD SDXI
engine. On the offload kernel, CPU copy and DMA copy, each without
and with v3:

  folio | copy | without v3 | with v3    | gain
  ------+------+------------+------------+--------
  256K  | CPU  | 9.73 GB/s  | 12.31 GB/s | +26.5 %
  256K  | DMA  | 15.53 GB/s | 23.83 GB/s | +53.5 %
  1M    | CPU  | 10.08 GB/s | 12.66 GB/s | +25.5 %
  1M    | DMA  | 16.21 GB/s | 25.54 GB/s | +57.6 %

The offload kernel moves the whole 1 GiB in one batch (v6 5/5), so
its CPU numbers are not comparable with the base kernel's table.

Tested-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Thanks,
Ravi

[1] https://lore.kernel.org/linux-mm/20261123053543.295467-1-dev.jain@arm.com/
[2] https://lore.kernel.org/all/20261128224616.66122-1-ravis.opensrc@gmail.com/
[3] https://lore.kernel.org/all/20261128225943.66318-1-ravis.opensrc@gmail.com/

