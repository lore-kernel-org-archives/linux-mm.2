Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6B3C606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf42bwUM
Received: by kanga.kvack.org (Postfix)
	id 9193D6B00EF; Mon,  7 Dec 2026 18:34:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F0EE6B05B0; Mon,  7 Dec 2026 18:34:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DF6D6B05B1; Mon,  7 Dec 2026 18:34:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 206096B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:34:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B289D40B6A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:34:24 +0000 (UTC)
X-FDA: 85518793248.02.DA1B0F0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id B0A2118000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:34:22 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jf42bwUM;
	spf=pass (imf24.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796686462;
	b=cs0nxY9cEJngnm5jkd3hWTBdVDN0FzSVom2/Yl9HXaJE+46QiNYJA3Y1Afp/0G9A1xT+pm
	INfgFCtGEs8TMx/uOpcPsVRJZYcbjac9QAbMDit/N3WazNIWMym0kQFV6zVIGGH8KjZOOD
	x1GUA+9E8ZlQoOa+dGvtMvVXyoaL0bk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796686462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BrPKX75OXGRGOJnRAHua/M14LGkD+PneG7FIPMLyfkY=;
	b=shz4oWBd8+WCS2lS+U91+8JX8JBZeHy26KtOs1EQYSU3IHfognVLsa5/FyFekvoYuL/lBH
	Tnswl4r0XBA18n6+XehkeRO6JhWgk4cKBGK4VD8EENqh0sw0NLxzrmfQ3O/RBvW7fICOa2
	yI1S4tsdr18sQSfbonBgVAX1rXbrVo4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jf42bwUM;
	spf=pass (imf24.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5E1142B87;
	Mon,  7 Dec 2026 23:34:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E0D1F00936;
	Mon,  7 Dec 2026 23:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686461;
	bh=BrPKX75OXGRGOJnRAHua/M14LGkD+PneG7FIPMLyfkY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jf42bwUMMjPDC400l7qYEGCvFQfYEyrfuxukM26109wEzNxvNlWhNJzibDojXrgSZ
	 nuWxx+VkWbnVCuJGLXSnapyQKTY+vkxH+LvDQwpy3X82t+ntEIYt2rloUpHjZDR+Gi
	 IXmy+rcxxbNUiGK0QwyJCgGb/KRzGSOiJ8FoRuWW0gp/+BLnmDVna7xnQKWQcXyEwg
	 1+PhJQSE352Yu8+sIOT86l/ezdOGcuBTxev+IEu3Ji2ptqfajgPKhUhQI1E4XN6OHe
	 17I6M8LlJY66oRgShBESST+1djn9rsQ/OqI6CtTwBbQ2C+S3ADpn56EZSZKi9gUnj+
	 xnM4DNJ5WHsmQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0EAF8198004A;
	Mon,  7 Dec 2026 18:34:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:34:16 -0500
X-ME-Sender: <xms:akIXa8CbdpQBLoaDc5ctm7E9D456dgTcDsb4kimhrc_Gcge454Iwiw>
    <xme:akIXawHl6jyPD2rctyySJYJ625N9uYwohsJGFRbPP4sWjHq4gxM7p4s-vlEDHDx5p
    8iibBOWyCTwJkhaJ0z8Mamfr-WB9F13BwmK37vcqAneRYeh0yAna-lh>
X-ME-Received: <xmr:akIXa2w0W6hc0ovrG28iA7uT7TFLyWZf7jEqfycgZBhpboWxemrSPMwPj_I>
X-ME-Proxy-Cause: dmFkZTGpDXYqCg3DkO8DfuZjvbsFtT2fUFVwbLgYXqQVcRuNKWKhmnPKbIcZAsFm0eqcPa
    nKjcUHiaJQMsfaVqC/bMAEn9aqOh9QnTvdqAojfUOVezX0cSDg6aJRDeCD7njw4xQSCM74
    3sTZlZfXIC7Bv9slAtzIs6+ZiA1s+h5xdJ3coewwhRtOEuxMI/k6XWyioBep17Gr0iQnK6
    VhI4kBn4j51J/rPBuHwP+wZYpK5ngAKRIt6t6zJPApyG1gQVRZ5DJv8b/lgJ6Lf0vZqbsB
    sLXci7mDIpRWS4RnIvgomajdrHlm49l1TcTu2NABbsJz0XbLtmGTwWI6I2CMMtNkEREKjG
    wMPirlQYZyy7jZVbjFe+CtrTImmCp4/gEnZTo9DfUHXAWorMHWPYyJ45OcFT6vaJFBGY+P
    rkRyP6vymc2fngiOvvDArsEr/mth1AI+j2Hb1qHuD9TsotunjDn+cMKc6LeIty97tSjOv/
    I0Tgn2OztRO6KlosdoQbjbsferP7SVOb3/Vj4BoKGN1HIqh78lujboSULO2qf3OQQ9xO9N
    Fc9BtuMwF3XSF96UqBJlDlLYfRTldlt3aMyBSSH7fwEUehLbANpu2pKBIwE9KT2tYrFiI1
    BRxMbvBcpSq2jXqtdpvbTW1IG6tmXrg7hWc+21Am7DZv5+Jl/oc1lDsPvPew
X-ME-Proxy: <xmx:akIXa41iQAwJSgqXnpeYwpaCldAap_qIgDO00WtHBSrDv5XLi7oIow>
    <xmx:akIXa9PMqcIFc74b6H4e1BK4k74YDXZGOPfvi2M9dvvTgU5nf8QMGA>
    <xmx:akIXay3S1ylaoaB2WbWVkJHIwSpYYru14nlRHST8odAFoWdRKgOXuQ>
    <xmx:akIXa67No5PtHo-cyKE_ZHVDhXzd650svrO1JN4Q9mVoXDXwcAx53w>
    <xmx:akIXa-dUr1ekXZdgJvbj-IU4gxvurftqW64vNYQ8z-Yt_OWzuYjsYc90>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:33:58 -0500 (EST)
Date: Mon, 7 Dec 2026 15:33:57 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 09/31] mm/khugepaged: check for uffd outside the
 i_pages lock
Message-ID: <axdB265k2AcATuJy@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-9-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-9-9aad65727632@kernel.org>
X-Stat-Signature: a5jiizmhamprgryaj5ckzeot16smaexw
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B0A2118000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1796686462-885488
X-HE-Meta: U2FsdGVkX1/iu9rDf+kKC4A1JhGTtPMEUV4Qhn/joFRS1VvKSRo65Kw1Y7ImM17sglV22xHC7gxagbJbkSAKv/irCm0012EDA0qVotUSdTyJifmRMRz4cAfBLiK6+Np14DXFayb83KJgZMG/S1b/RbNq8FdcDMMQBd/oCbtPIUKq3sYV3mStzGGlJ/j5QnhdSMyGIIQe8LWS6IEhRZf+rXrYDTwmkFRQLEheJIaWS/o/LQ+PDXZbG4BNKkOhw/bFww02XP4fnHLEKZAkoYMI/lr5449kQ9KqumTQ34fmvdQs00MRDetM89zw9Be4U4ycN1PY3LgaRcw6xDLwGVDo0pSQDhgr8FeUg+bKelRC7FzaAvPPsp4YAPLz8GNekuZldJta/xoLNBeNFmOrrP2Kro9e6ZBrlYVlwntlceeRT0Tg0RnVsWcikr//H2NMIu5jIp9i8LWh9hX0l1Vk9/pn6tJm9TAoIjxTF0ZD7xGDedyxKHb/xOdP72zFAB0otRsmNebPSW6IVzGFL6G5St1hgEGfTI49LyYit0Vy9dy95EHNSqdvCjgplZlCMccv9d6PlQIx2KXInGuMjYtrsHN4VWAnffaoHvHo+X7RsEyoN9UeNrq+inROfRv5JQlTQmvwKZiMf9UlUhaAVUrPnZrMQzWTVCiSNhFh/OeyOFMB1u8EdUQ/++ncEeTvi2gbJ96aVcH8FsOOaePrnkhYHUVjZFMtC3qGCrSwAa1L9q4xj4+qq4uiZCSJaj0blv5Hxj6JgG8aZILJUVW7mpp6+0oMJGnBcg0CyazpYAIsVqK+/V/aM4dDBuwXx3yaFUGKlHyr2os5E/oWUeDiRTMfbiCBXi7u53zsnlCqirIFzh/ADQ/A+8GcDp6JV3IZ05pyy2HWgEh8DiEsefogkc4hEUT1lz5xORcFsgFyFabqG2RIiNHua/yn0wuxgFWzj74juNwhc/z6TQMEcOXknhMqnEd
 yhFqxbOl
 RpWZoqha1mXi5Nnen0phORSAnYAyvU8vi/gh7OUPXLM+erd9a1ColdGAVPhmxFlNKotI3SEQ4dvEE/ibMwclvgQVOmFJAP7IzElxKBTBFG4g152U72hJ8VLj+x3MnX5HhBgHTiw0jIdwfJy+yiq1NfZJM2KJpvwLdD4SJw3UtgAmRr8CjpFbp6k60sv/Lg0k2O4DaVIrxMtSsSaN2ZI811Oj7FvCpyMUCEdgTfDEm+m9GujiDg50R6G8ajEm7UAzLIgRt34KHDq6ThxEQzYaRvE4No54DHQRZRHABUYek1DfeNHM+ChYZ+jUX6kcrYsB6zElvSEBfKVvlPANosjvrN2/98ZRpNDug+G/VydsAeOI4/Sh/XiPrWhkRLBze3s6+Y4BdBpKl1/C83Im9UsLqf4u+wzhc39YbX0q+7vmjizD9D1RqxBos/+2oh6TTvce8/nbS3ocb2WsZlj+w8E/qO27ObFyIAvNMFM1pDVKa6CdmpQjMIImm9tfuu89gEEQmrGm65f0FD5kWq6C2h2NtWHptFVNWiK7nYgSYUeLVkiwF172eLazdLkl6t4VIsTG6yQn3YXoEqxuGcTeNRlfey+CYFx3CdchB07Mf1jdyJqyttvMk2Ti8YpA2gGf/emGKJaMpOAjrm5LRuCjXfauzPPx+SXIhQA7pc3WP/rbK9ZYCNYhu3BR6wcuWi1uC2fUzgN9PEHywaJnCjYGsXqrwLUnu2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:50:00PM +0100, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

