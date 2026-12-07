Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6C17606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdRlMuQd
Received: by kanga.kvack.org (Postfix)
	id 0E8E16B05B7; Mon,  7 Dec 2026 18:40:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 073F06B05B8; Mon,  7 Dec 2026 18:40:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E55B96B05B9; Mon,  7 Dec 2026 18:40:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ADDFB6B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:40:19 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3631CC0B41
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:40:19 +0000 (UTC)
X-FDA: 85518808158.29.D47FD52
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1A5031A000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:40:16 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DdRlMuQd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796686817;
	b=0/LlmqU3kTYUPOrJb2v/eMBghwL8DcywDoFhS/GilKXj7JuCifZu0ua2+RTsWV0tm6I5cd
	Stl7IdSP/0Lj5osk9cwBTv11HYFjdH6+NuTr54oeG4WtGy9XzArNs0YTx6LqEMqw5QVEFQ
	kE8qld6T4pYzq+ioYV0Xhk8wekLHtU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796686817;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=luCfRq8/wSwlyACMeNGdH1gjy9KraIi2MIPDKAwwUzA=;
	b=u/qQ7072hiYIicbbk2gUn5iauDq39pqgZwxIPip7zaq84TG4oqC1GvTa/NRSc6yphfRlM7
	VmY0Lqz7j2DoEdu3hg1OyUhWrPa03+JSfx98WeS00PmvL3hPj/EufWwiosP32uv0sCxmTl
	Mk8vJ2aU3wAjPvL+Vx9qIYMaL2g+DFk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DdRlMuQd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E33140BF1;
	Mon,  7 Dec 2026 23:40:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26F31F0093B;
	Mon,  7 Dec 2026 23:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686816;
	bh=luCfRq8/wSwlyACMeNGdH1gjy9KraIi2MIPDKAwwUzA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DdRlMuQdkgCK3SdVCuS6iofhgHBPy+/MIAB2So3lY58ohScR80mF1R1DU3tVjNPq0
	 1RL0c836TBtxk/kOvbOTtwWBDNa6wXzb4dmhq4y3z9MbFfELKGfZAleihSfaHx5Yef
	 C7aBJLaCraIdz1hQcFtyL6zK6AW+NnQIb8tQhMVYhBcqmtK3MY21MFwW52mxls80dS
	 TKHv7akdogDjVxrYYwfY5S3bz6/y1qS4aINsMuEwkdV4l0GWaZJqiozDJrjoF+oCxn
	 pgLmZoExy6hmPUCM+fPqx4M0QmEbUGb3N8nV4Ai6+J3ZqVCPYe1aNWsEaMcEVOOENK
	 JUML52vMsrTDA==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id D1FF2198004A;
	Mon,  7 Dec 2026 18:39:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 18:40:10 -0500
X-ME-Sender: <xms:zEMXa4CwKzVz2B9lHgxBZd5OWdiWpHUKt9wNIDCS6jmL1NY0Z7WqEQ>
    <xme:zEMXa1nl2WuSPRRoUgzVnGUDVnfJ2o_y7VNR6qFFdk9vz7VrULHcUCcAUnb6OAMvr
    TysnymZyIw-yoyVFMrfZ62lYCeR1TLn_0U6fAsAfUWLWvfI_vls5trUTA>
X-ME-Received: <xmr:zEMXa8EKG_Hprj4JZW5Tf5QFlH8WBCQtvfwJbZ114c2mG1eW3W8Kxw36cKk>
X-ME-Proxy-Cause: dmFkZTENR5wh5he4GaJoKyluA0BBK89ZSKGBvxt+XdfpwGUMgFvCPCPiCSm9iTcrq6WXkq
    v5RJaqiU7NHV5ob3V71SeSwgbsoCPXj3rRjTgMuBkGbRpqUDLklW+0fyMvQ1OtmlIV53/F
    mV3S1fYARkpgyhl+DaM6DY8gqUbxhV3OjVJ5G/N9/T4JoPXnqhcVHd2RtPFc6/f1R0xx8r
    uPsIZg3xQJp8Q7rm/Q6BNQqu4j9+LBa4rGv+dSbYJsMphe+gdbzkXYXKJ4SEf8HF8WzyRV
    8gkb/3TndP/8Aw/GkgIc0ahM4BSwaEDHyWdK/U6bjUlEHgmrjSSC4jMHtQquuelR95D4BT
    b67+btwqxZfsc8GEy+hdSnbETHcyxkf9Z+SC8WksiJSg0PGePOY4R5lSiv4nFZrpast81B
    ZeWaZ0h4zSyD5BiznCHalnKF1WGWeP46HOuaBQhvkRZoqzTRCcJEaWg4cLdOHDojE71ZEF
    xCVpV1WyTSuBMydRJS5+IT06ZOh3XQ+Mz8Y4GF5tr3x9QhAJlOVCXNPH3CDkxTjqVAaohY
    GaCZ922dAeKbZPGXxQ9q0xQ14Gp2JDe6gLglxkjRjY+tX9z5KOBMbwQpulrxk9sOKOR4/c
    oprwRA12ZnvusmUby2qMzpiNPRKf+DEdbQkd4BjBiShT7VU1uQCfG5MCPAsw
X-ME-Proxy: <xmx:zEMXa2W6tVW0n0nKeD-5pvw9IBQ--dHUXWSDPfry-lOmNoJ5aCMjCA>
    <xmx:zEMXa_ztO1mz_mqPf4jDqwJ5WKzKWzKUiroMZqpEeniRHqbDeW7QPg>
    <xmx:zEMXa_2c6j7zcORdZYSlw1kgO_KIMzmJJMkvHztqO0waVRjSr2bOQg>
    <xmx:zEMXa4Y163w8gbJ_TVjFE7Rg95LmeiGXyjAREQg-focgJj3fAg_57A>
    <xmx:zEMXa2wqPpn5cgtoXS21gsLN54qxwQqNAJd1F-j3Sw6obLpcLBALWWfL>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:39:52 -0500 (EST)
Date: Mon, 7 Dec 2026 15:39:51 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 11/31] mm/khugepaged: store new folio before adding it
 to LRU
Message-ID: <axdDquzqBkk5SNnT@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-11-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-11-9aad65727632@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1A5031A000B
X-Stat-Signature: wo6xxaqmmh6a7enep5ob9qjoqhzk7ftq
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796686816-323035
X-HE-Meta: U2FsdGVkX1+YRKFlUbTcfIbnGEqTWNV/fDpfWvdggDUocqviIpy4RqftBqY1F9wN2ZtXbe8U0sSqNpw4oIZjA2Cu5B4jfw9TO3+QDZw5QKfB5e7H5PT9RDHQswdjf4Azsp00SNbhENBuX+UYLWMQ3NewDHjWITQN93RaGT6/SsH/261W3ROqvTRmzGgS1m5KxJu20OC/CoWem6IgP7a/z1Do5ME5ezY79TjntNzdRi0Tl76tvjrVzA423V8lf+lc/vm/ADAteJWnEbAQV6kZZzo+yw7mhfOaC9p5phKIDKujkItLEorazlDlf5o2JsG4//i7PHLab/mUMoUEAVW351v1vDByHJovzeLW2GbKVq9vK7w28xgogjWjC1AExc2tlqN4bYnmquOO2L0K71HdaO6KXmpaQty1Ax+dSUUgt9hEkP8Zt5tnNGp4+tN8XQxd/sibNa/Pd1uZh3iImAvf22Y9Us9ZvTu+07EqRx53VAset6Kx5N2/M7ZqSPxE59753UXrayp1tbeLZaqZBx+aIFLI55rR+oYih4OYmrlY/K+0TKPlMfYV5c/N5QmB0gUP3FAJXgD+C3C9+/0clt2IJ+s3/nKqZE7slI9wN/6Il6HyD5jKmdXn+x8bn8SRWQ4kMy/A4lL/ultXvkn9LgjibH80Kp8kUKFef1CuBx2BUmmGuYSv5f6cXylj3mZ6o1b50nDjl3OIf2avhBWmrb7HQ4Pnkrr38ppKm9Zx3/5svwWq0aZpwtZIDDoRtqNm3dlx8I2Rhu9qD+tlB9dLObcLGLL9Aacx1kky4QS3nwbXYKlf8iioVvZq3KgF7BxY05CGdnzxBlPVEBUhRxzSDduE8tRHFVjRJQp1XcN3CFmhKiMScQ7egVPPI1Bv2sCEfC9pZ8tgtyyWBkCXwcmzTWjR6FjExZCILnb6TsJkdbDsPex/4u5gnmdIbPIBt/KByQZVe6+x+IqO0kohlulA+2p
 6/UVttJM
 5/OEGWfKr1SXBOBlPZP61RfpulMi9Ep5nyesB3W7PTYVTzpaMZLkSDnVqFfTZZWxORJnBsucm/fgxZ/6GQ9gMyg3MM3aPKv9dMEY+NN1ysPPqMfVlpJM5rtP3goeqa6TPfp8KwSSmvRZCLhvAWEdfmbG0UOnZQ2w8W42rjjud5TLAFyb4MQ46DnB6e443STT8VO2foj3tqNBwS3H18GuiKsqrLZt0vGctMXjkNxbccDRZM5veEQ5fonkkt4PtY/PaCQwMwjj5GSscg5iUYlsIYDjYOIYnGEq1fDLT4UDMYhIRfiBnp+zzeKgtvmyZS1EXKResiYqqWxG1vwMEqZAo6YjpDdzQl7VMR9CuFWfP21IAU25ho8nbM22JwSHurqUnKC84ASWGujtRFCqSjdRUGsFrMZaOo9uPw9hA6OkEhzczK6MWFhm6TGYRCEciTQjjwkzFazF65gVeiyCoh9nGqBdUGp/6aQbXVUewqJcWqnu0ZYblL1O9rqEbKXd+6FNzT8xWXtCv4F5mbVzUwEWB934x7Cb0ZMmKcm2jIdXQLsj+hpkyHtNYl4m96lFqeQ/k/hhAZjaR0CGP1c9BzJK3ZXprE56g4tyE9dko0whjMJvC4O5hSUcNs+4uFIsFS6pTdfQHMhe4eCNgc7UHuM8kcfbmPikK3m3+1WWYrboonEdjZwWquJ0mWBz0LNgn+L9C+VDZIn8Ngzqg7KH2lY2VgfaeSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:50:02PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

