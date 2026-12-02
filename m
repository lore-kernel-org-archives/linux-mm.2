Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 923B3606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK+Bhps8
Received: by kanga.kvack.org (Postfix)
	id 6392F6B05E2; Wed,  2 Dec 2026 06:02:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EA006B0672; Wed,  2 Dec 2026 06:02:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D8A26B05EA; Wed,  2 Dec 2026 06:02:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2227C6B0672
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:02:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AD20240298
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:02:16 +0000 (UTC)
X-FDA: 85498753872.12.846E1E4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 02B28C0005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:02:14 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oK+Bhps8;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796209335;
	b=eNRY+8ie9Y1UAutGWY+5F/S89j0iZyetavGoCkL4VNwatxA7KyCUbiql1R3iGdjCGtfn8m
	eEaYEhRDqZXnFg7e+itg4a/LqvmlbyM26brWW8zaixeAZxW5FGa5ugqEzfQhN6zLdEZm4G
	q86KjhIZNm/Kmc6pGa1oYzo7Wjg88AU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796209335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GNSYAG4HEO7Q2psFLIEXatrPMJUzIwLtgewq1lI3x6Q=;
	b=i0itidmKZEXQWypYXcu9iSBLFeo1DKrzejNXy7c9NITSRrBn9AnQJbrJscvTg7MxLhPQBy
	EDrtP+SLGbIIfX68SZrte9pH56ZYMGQxZmysfVQB5KsiU1dULV2PhmM2jaY7VO3qVn+Wf7
	Sjea9DyiNM0rmQ8Sskt3c4mTcp09Qdw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oK+Bhps8;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B8154031E;
	Wed,  2 Dec 2026 11:02:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26F71F00919;
	Wed,  2 Dec 2026 11:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209333;
	bh=GNSYAG4HEO7Q2psFLIEXatrPMJUzIwLtgewq1lI3x6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oK+Bhps8N28HY3+9/kzZ6tIwXLbtyJIX9fQFobK/9IE4PVslFk5WaLBJqjVMGkrmn
	 jJP6xoWAq0WTCyVrq98buSDEKiaeeWo6Q5rhHtoIWW0ak0elBZYu11bJt/b+QLOfHA
	 QnJBx2X0xamRnSWNCyIYacaDAe2i4lZM73Wk1y3+VEx6HhTwoOwt38bUz+Xx2EanPE
	 OsrYmvb1cMC9D72LaeSKiakMLcch3ICyfkJC3HGRgTUvqYY8qJTKqHKCnyKKuQR6wf
	 X+DYPnzJJeTbSVqep7syBdHgX8JqYN8VCvVJ4z+BgZs9TzF+avQ9G43NI2+PmV0yy0
	 aUsxO3wnJ3mMw==
Date: Wed, 2 Dec 2026 12:01:52 +0100
From: Christian Brauner <brauner@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, SJ Park <sj@kernel.org>, 
	Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	John Johansen <john.johansen@canonical.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	damon@lists.linux.dev, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Subject: Re: [PATCH v2 05/11] fs/coredump: convert vma_dump_size() to use
 vma_flags_t
Message-ID: <20261202-buche-abtropfen-uhrwerk-c21869630581@brauner>
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org>
 <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 02B28C0005
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: 9hs8tkx9hnjf98ub3d6cnk3om3p7hk35
X-HE-Tag: 1796209334-679692
X-HE-Meta: U2FsdGVkX18O97CxJbGlgGhvHDzbr7k4pexSZPvbn6wDIMm80aF+qRSoQLzxI71/AE255+DhazB3BdGsN8ZcgiPMt5WvGB33/ymZp/Eb/IYj3OKVbTfqmjeT1TOyeyV1eNo5E6Je5RCuLJsTkG9Rru0uFYfbTE0IXWeZuVcsZ0Jc57P0ChaLaxfP1q1AEY4Gqy7XRe8+QJo1ZrqKEPIauqE4kPfKiEUW6L3Hv3HWnTAm+XLwFoKdg4483ubRsJE9xYfeaMvx1v6A9ljRbeeRbmtOuNGCzKS6v0OLq5sxbAQRxjeIz4g3jwdat6GTZmNBL+Pvv2ZWzfBzfcu+4P6VpUgdX3wILQVz2SVgKBzcq72uMM+H0ttsnGlgoMTqED2tV4V8NR9fAXOr2xQ3p+EcBEcAxzQUSPnMIoKSw65ZHzTahkwbUGBmbPWiWVbj+PnhiJybyVn+H9uLCXr7g98U/wrECUAB9rG2iGROjZfdy9W8ntAY+qnZ/WRAe3C06nclagVDUPIMj4DtQ2XHF+W752f44QmsTmuMoUelm0+zr6oE8ZVGmzhEAeDEdkUKCmhc6HZnSVZd+97E8j9nMFAMHVr5gMRTEaEVWjNjATnzmJOw+UK5TKIamN8cZ0s77uQhcc2ILWoZLiPFW3N76D0zS8LqNlwRGJ326v1EjsiXGynTavPrk3rrq4qM2aQvVc2hxnOeEcD9Gj23o59RkBFzdi5Wsh1O7MxHFx9OzoM38ql6FnLWLQEbseKiDgfys5SNz2MNgV0zF2snZIg8pDjFaKPxCsWneIO/bjYQFoG7qfW9XouhF/1wCE+TpntoprRjvQfHgNx2Oes75jey2005ef2HA+JAOaSYnC99CsVjCEJ9jqcEJs58br5uDhxUrnmUV/rsTyInt9Br3LXF0nxaxVvfst0Z2Qd/8VGiKa2TNjj2M72R/B7aLsFhXNPDQZUJdH8G4reVElrEM6ig4vg
 BBIpQ1Jy
 SLaUyrhFkhmUIM7yh9Pfq6p4uo6c2FoNnri9QeTMVc8PvT5c4aCUHr0j+aCOZeWSSzrML4gy7h4vgUyWf0fQifsJe2j9dGXC4dPmKg3vf+lez0naNu/sDjugi09uvOBQelM2l1QGT08X+NWdqwttculkujs8Hn6Ka3HekXd/yZO8r6q+lI6KrIV8Ximl6cCuxbi+oXlJJrtt9thAfXWJ9IPtcqbIR1ptTbZtS7r2SHwkpUBZrmwtB9qQ4yuafuZm0Q4nWyu8sjyt9bqM7f0bgDaNXrgGE7TdCiJt/kgWijXRQC7gr5j8xmKPHwY96SA8h9WGLR7zn2XD22oeMNoNFja4Ivlty5zAOR2icTHkmC3lw1Ws/Ldn3mdCroDliirA4U2u7YQyS3btTJbj3w16yt6AywB9GzyavRcBMKrrvA+Yne6Han1Zy/8MRE8K+twVboxbzIpw7E7JmxTB6RfFw/WGLjAbfSVyLE1cGe1U9H5QChQB2LDXeBMeZItU1oG7/GpKXv+e0xJZ/4Fuiu3ppjJsQp9Y6CMJs8yO8VAXGtzXBIikye1Yc8dddZo2L4oUwCLckZh9SpsRJT90/3vWphFZeDmTFQdGQul60EuwpnVrg8p/O3HBIQ5ZEGYkRe1UrRHyKEgN+bI97i/HbP1RGycyNbzTG/ZaPZrCqeGZB4YiZ4qg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 05:07:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> Replace use of the legacy vm_flags_t flags with vma_flags_t values when
> determining how much of a VMA to dump.
> 
> The flags copied into struct core_vma_metadata remain legacy flags as they
> are consumed by the binfmt handlers.
> 
> No functional change intended.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---

Reviewed-by: Christian Brauner <brauner@kernel.org>

