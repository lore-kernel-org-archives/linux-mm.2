Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F93F606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grysuR6j
Received: by kanga.kvack.org (Postfix)
	id D94ED6B05B3; Sun, 29 Nov 2026 15:16:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D46346B05B4; Sun, 29 Nov 2026 15:16:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0D6D6B05B5; Sun, 29 Nov 2026 15:16:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 417986B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:16:16 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AE80FA08FC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:16:15 +0000 (UTC)
X-FDA: 85489263510.04.D457721
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf25.hostedemail.com (Postfix) with ESMTP id BAF3EA0010
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:16:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=grysuR6j;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795983373;
	b=ovh0ccx76i6LnwZjx4BZy5DVo74ilyqd3ikIVNqfcAB9GWcXAS6ZU/HyCC+a+v3YTWCu3n
	Bj751Y5Dm+goNEiuNb2Vw+qDQzWOosIFAz62EvH2RB/Me5wBNEfz1WKTeYSwMMnm1rH8S4
	dAq4/YuDRVOuME3mN67wn5AP+otqQn0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795983373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
	b=jVpjGl1QynuNqnKMwujWN9YBE18hiGpDdW/UhAoVuyHQUHsLe7UGiUl8dfQTq62Dxnk017
	jD55gDPTNHckDpkQXWwOoz/HxCTPV+FTeDfJnQ9Zxp1Iz7OlyxZoD0UAvVBpgN8d/+/wWh
	OYhcK5lfZHqFlbIUzbHQGXsCMsPyJ/0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=grysuR6j;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so75249385e9.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795983372; x=1796588172; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=grysuR6jjZOKqj/0twUVCJJg7at2ljBYx2qPJ/ts30TfSz06nZDwEpilnLSWye6ngk
         U1CuuOJ56juFigotBNiO7TBveFSh/p+5D/cfY8O/GKJnlk5MqDoeBNdoXsFCbEuoFDjp
         eIjTqBAznZGKvEKIgqM98Zbu+3I8P8FRQwgopiX0QahsXzpQEDNNXztppBpz8UmI3QBy
         es2bStKoah1QVsa/PxJT9euD2jVruIzQL5l3Qt+RG8b3JtG5jil3iGZvxV3k6GT085As
         YCQB9nuW/t/WbTtMUEIk6iRW6TJNd8RbnH0fg0D/Agmpfck01vyZw1s3+VoIlm9eUE1e
         nIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983372; x=1796588172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=U9V2OjyG/V2KBwroTn+y1c37cBrBvL0bLX5GlhL8Xby26UCLc0EGj93DBMs0kM5htq
         MyS8PTaTohu8WoESseb8WyqAGwkZWaLXeB3hkqd0vnQCssQnoo9GRFi6NqPceDF0aaDl
         7R6JknS/JQhbFoTJjoD/xHAFK6SInz5BxtCzCrw8bcV7O1ic8L+LSYT1g2qCuRxsF6i3
         y9UzKX7XbH/+mDCVDiWrsLLI8sk/2FIntAycGhRnDy+FHxYm+m/eIdh4lNRHsrtSFMzD
         eCGVtnHXxB8wBMQALiLC1I9jmf9k29v813haKO/rq7XE0l3cWGwL5r6PjaorkpIB1hx4
         mwMw==
X-Gm-Message-State: APuU4Z/y8T5HiSjI6lOHiVBISsSysVZtPYdL9MHSfdc73QhxsjGoH7um
	CNikQfTSTDGkr25Z3cyeo171xOAb9/CxnkJJBGGYskaURts0suNwr6X4
X-Gm-Gg: AZFdTZeuM6g/4KoanRM9Ok8DXuUnB+cbNlZzkPPEb8FitFSjIMefCnjKRCmBY0EK4Tm
	NZEBpqSfqwo7EeLxKthF8egWg5kYy/ixzBZIN2y9GL3TcJeV2gaXnObwP4LLjIShJommG/aFj5P
	2wlPIpoHCCFRlXQC5KYBJbKpFu73AgAXur+5LnYiQSEOnWokOscp7r+uTIZuNuY0VFyPHGp+TPK
	MmPSwu/MsUWtjF3NW/2o9sHOKW+0LwUCBsvW9rawhKffvr4XAREAOaBLWUy4+UewFTrL1MbGXOj
	v1L471JcRCwZ9em+CV6cVR3O8fO8DuUBGv9KbMC6OxE+vCoqUH8Ek80zZ/JbOXViKeuSAx2F2O+
	jF//ESXqnX/RHuJsfekke8woHkS43IRrHnsWa4d0oQd9SiRtUBHiIxRKk7yeaj/vPgKJcmKK0FC
	XhD/kcNZAvwtqdSTX8MZaYk3nMfWsJgNX4ctdbxDd+gGNjgdLnDJvvPx/KuXILvAbfPyrFMrnBl
	BSZHCNvi68fv49bv3ts0pmBJqfLm/2wZVfrc75BM1Ml8SMfVBimsrFG4aPj9cig1RqjFPpjOI1P
	uCrepANLwceV5iYA/zMHzGCv
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr673569435e9.22.1795983372220;
        Sun, 29 Nov 2026 12:16:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1369686895e9.14.2026.11.29.12.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:16:11 -0800 (PST)
Message-ID: <8b84555f-06c1-4af2-94d8-5fed898977ef@gmail.com>
Date: Sun, 29 Nov 2026 21:16:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5e4qk4uob7xowrdaku9wfdw89m4j1zny
X-Rspamd-Queue-Id: BAF3EA0010
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795983373-959473
X-HE-Meta: U2FsdGVkX1+z+nYyTqCevNcv303m9QKyVcuetvdjeECM76aIUOBM2EK/nsoN1caSjWPLwn3IIwGT0KWmkFbOz3JuhfYamRUAHRowe1f9SGiNR1BUn82XfMP2W1psmKSpmeCx0kAaReXZUD1NKTyZQo/iUhcEEZ1KyHgYESGUnbn0jF49RdIEPn7Wgk6IJ5/UyyNcSClIYojGlTaorMy3/fEfjaYDPnx9vmEAU81GCwEATuMTIL0lWq6QNz9xn04DCxG4f3vWLVjVghmwbhcEqCpPBjeRHAJZWC2OQtV1KVMhlnEYw8+nF/e1yEjRuXiynustK201Z9y1Q+SvcTzz8GZhiOFsHKroIEFEzZ3A2SkYA+0MxtqbQekLSev97o/+sQoYkR3iY6uerySBwMRtJRlqD/oLRGgwX9eXWadoahAFjF8xzJdae95HrlqeB3/ceMxdXg4axRXGWT/wDfHo6OaFUpsSxuSq4xQVAZbYy6JTBbZp4I6sUBBetvidegGGGMLKbxl1uDtzA7WWYuk1aB+KpQDdqdO5H/3C+o4T01nHgmwdllNo7dQsc1Xnja7cSUyTETgth83u2O2JsKJ0bVdXMiJObBWA9U6pkidEJZ5mbV1DkZjyx3ByszCsTq0kcQ03k1PchOPt1cQj+uIdRoTqWWO+Blji1T4+mUa63XaiAgAFDQnrLc4wieedLaaHzLMdJVjIefjLThcTH5k6p69s6PbkIrfNau0B0xh83+Wr2I9NJa/Thywr74BcbhJ+c834JN4tIk2YAlXXJpgZzWsVlDq9JUbNSWE9Ue7NKdNvFWkjnPeIRrXkBmtRgSvzwup4OASfmsqUKsJzpSsv5M3wEdbu3qI8a0EYMbRE1gs6cb/YY//lk6UDfCpZLO+mVV+w9L/Fmh4fOVVFne6O/hSjQ+yxvGkq1qUXarXAo/RF2L+VLwVpQgKDlvVBOjiX4m1w71XISvcwRVEoKCu
 fdqXZLmh
 iFjOrx099CSS7d8mq+VE7nTSTzuOIta3eBp+KnD2c7rmdN27mnkOIYaBbUthuj2pFCzUOk3O+krSuG+VvgbUjkY+BLgL3h8/bbe9ZQ/5haoDCIJHj/b4KHQKibcEIB7vIiEeLL0oq5Vc6XZj40tCrxlYZsUwPNxOtAgJmddSx0P0gx4rHM0buEPgzCbx3Je9JmbaXKiyPYrVyV66OnsCLBFqsXCuesFK1xIDxG6+pIYyzBuqF3subOslaWTjPCRyvyuI5MsUfYkRwMdYKOu4xsv0nEyx+Bekp3jG+xaRG/wbeGItArHzLoSwjsW4/Ru+qy0S2ZxB9V1Mms9Jz7Y1xirPSDStuF8egRwqFbdSBlTV29gxQmMgkb8JyRF2QhgTBgAcrRaL0Ez+KOieTWBg1RYDEwGtt8GsphsPqTBNL81NKjMolzHb+oxmQk4vd0H7/O0a4fzI0+ftcPoUiZIbdY72XvyBmiiriCFc66xNPTscUNmnJu1dVQebqjlyefhjRtfHdL3iooOcuOqI6jHNzHsAmEImYNvjyAk/UJz0LVDAmB/1B6MSnKRzdriCXJg092BH9d0RI6rer5BURr0iS6tWxT10nWE08YX6Q/HIX/ZwfeF2QNOSq5tbieHziItadtNAIuG1QB3W+Cx1teiJ89Qtq8EhQH4MJgOaKUR2oIl8jVVl7AcSeG2XTMUk1PImgYfNx5yBJK7N7S1YznJy9m6sLag6u2uiSBCXu2VvzXyeDDuxZie7mhAwL0J5G3Fz+4jk5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 

maybe is worth mentioning that the hang also needs the range registered
with MISSING, IMHO.

other than that:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

