Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF8CC606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 18:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/QDMGKL
Received: by kanga.kvack.org (Postfix)
	id DA6086B00EF; Sun, 13 Dec 2026 13:37:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7F006B05B3; Sun, 13 Dec 2026 13:37:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C970B6B05B4; Sun, 13 Dec 2026 13:37:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E0BD6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:37:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9316980140
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:37:36 +0000 (UTC)
X-FDA: 85539818112.14.371D183
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id C7EA214000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:37:33 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="K/QDMGKL";
	spf=pass (imf23.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797187054;
	b=gWMNc0UdPTPin84cPTwSpOWybOQ7cO/iFNbeitDYRo4JSQdOlfpMOsUPNTADy6Q/i1eIpH
	h2FVY9NeLsPm+NMTVprUzQQud01c534CJipkIs20mKYBx1tTgwBIf3KhpxqTqi0EybDVvs
	3rr+HoPtmY9654HBdEyrZxfbzAYYtNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797187054;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=A1lWZDLsVlARGc0v/+lRMiv/5tWJBZfNpAdtGnXprZE=;
	b=G1ryHEsQJfAYiI5ELrh+jRNitvzXPXPQ/BYWscdUCC/m0fjKqRu/ejUt4gDUfPIrqmM6kR
	3u0Z6cKaAtsxZfBdywYSsPVcm4cbMldmPNrwklLL350XbnpH4lDFlsUrsQgumFCmWk/90p
	pP6vZn3PMSvcWg9wd9k1uYVKKNXE81g=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="K/QDMGKL";
	spf=pass (imf23.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 353A740D86;
	Sun, 13 Dec 2026 18:37:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F701F00936;
	Sun, 13 Dec 2026 18:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187052;
	bh=A1lWZDLsVlARGc0v/+lRMiv/5tWJBZfNpAdtGnXprZE=;
	h=Date:From:Subject:To:Cc;
	b=K/QDMGKLip4CpzEwtRIbegWvuuFj45VQE3ZUchaShFzlKFtQJv/JGSba59MpWHWSO
	 dOJClaQa7Zx42JHyJzKgsu3unacSiiBLJvOiruVk0sEPhFrzIRnn4UiwcwihWNBhWs
	 Dcv22kdYWQXP4hXa07XWXRgeQ5BdbVgl2n9tdH9yDt65epLJ8NNG18py7fEgSO2ksN
	 BQRnXR+Dodv3W+fVK/rv8EGcDyeRczLxfSq2J7Q4b99mC+R62tqfukzMpx2JsZadYy
	 fSg/CyRlTW2X770orbYKFEg5rxReiRSuYFGEUkQ5DbsXHUAbERH1GeKz0yNOKszUFW
	 0/YNqPEn+PH9w==
Message-ID: <e3ea44ff-6e4f-4ccc-a3e8-79e4f2a6315d@kernel.org>
Date: Sun, 13 Dec 2026 19:37:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [GIT PULL] page allocator changes for 7.5
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 xsFNBFZdmxYBEADsw/SiUSjB0dM+vSh95UkgcHjzEVBlby/Fg+g42O7LAEkCYXi/vvq31JTB
 KxRWDHX0R2tgpFDXHnzZcQywawu8eSq0LxzxFNYMvtB7sV1pxYwej2qx9B75qW2plBs+7+YB
 87tMFA+u+L4Z5xAzIimfLD5EKC56kJ1CsXlM8S/LHcmdD9Ctkn3trYDNnat0eoAcfPIP2OZ+
 9oe9IF/R28zmh0ifLXyJQQz5ofdj4bPf8ecEW0rhcqHfTD8k4yK0xxt3xW+6Exqp9n9bydiy
 tcSAw/TahjW6yrA+6JhSBv1v2tIm+itQc073zjSX8OFL51qQVzRFr7H2UQG33lw2QrvHRXqD
 Ot7ViKam7v0Ho9wEWiQOOZlHItOOXFphWb2yq3nzrKe45oWoSgkxKb97MVsQ+q2SYjJRBBH4
 8qKhphADYxkIP6yut/eaj9ImvRUZZRi0DTc8xfnvHGTjKbJzC2xpFcY0DQbZzuwsIZ8OPJCc
 LM4S7mT25NE5kUTG/TKQCk922vRdGVMoLA7dIQrgXnRXtyT61sg8PG4wcfOnuWf8577aXP1x
 6mzw3/jh3F+oSBHb/GcLC7mvWreJifUL2gEdssGfXhGWBo6zLS3qhgtwjay0Jl+kza1lo+Cv
 BB2T79D4WGdDuVa4eOrQ02TxqGN7G0Biz5ZLRSFzQSQwLn8fbwARAQABzSNWbGFzdGltaWwg
 QmFia2EgPHZiYWJrYUBrZXJuZWwub3JnPsLBsAQTAQoAWhYhBKlA1DSZLC6OmRA9UCJPp+fM
 gqZkBQJqFFy6GxSAAAAAAAQADm1hbnUyLDIuNSsxLjEyLDIsMgIbAwUJGtCBUAULCQgHAwUV
 CgkICwUWAgMBAAIeBQIXgAAKCRAiT6fnzIKmZJIUEADFx/tREzUImHrEwVHeSvDFmA7tJysI
 UVrlvrM09E7GIuzphzv7jYmo8n3ANpCczLEVr4G0syYQdTigaZgv3+FQDIIzhKih1IHhu1Ei
 XHlywNWKnQxxQEUNi5Mwx43wQz5XVw9F1A7gtKBKNtfogO511hAbrzagrYajyQacEJ/+sfhZ
 9Da8ltHIXD8pcYaHUfQgEusCgmEd9+KrUwrTbckFKmYq5chuE6yJ4J0EmWknL096jIE6CnzF
 FRslQ3B1UKDjxVsm1ZHfir5NeWszLkTvGFsddFaWTgh8UycESG6VQzKXjjewXu2pG7YQYRpj
 QKm1W5X2TkwWkXRBZTmfmbhxIUMh3+zf5wQ463rSmDN/8v81tdqBtAW6rH/kzg1GvkaTHXn0
 507yEHFzBksk2viAuIxxr7km8+/KARYLIdGtx30EG8cKzAUZOK6WqxtNCsXUJNrVE8CWrCaD
 icoNu7Fs1c5hmPHdSTnU48ce67449DdnO4neLSNhRiGlMHJgfJUmgrxu/hcYeOZ3haWmEQ2w
 uW1Mh01OHi8QZHCEyAbABrPs9GUgccc/4eYXX9hIgxfSkYzn8f+8NuIFPWl/0uTvjgqU29FQ
 SbzOLxHq9439Ox40G5mS5eZXRGxITYR+6TXvRGI6P/264jvflnr/pDGUttaikU+0W+1uxgKH
 cmYbEc7ATQRbGTU1AQgAn0H6UrFiWcovkh6EXVcl+SeqyO6JHOPm+e9Wu0Vw+VIUvXZVUVVQ
 La1PQDUi6j00ChlcR66g9/V0sPIcSutacPKfdKYOBvzd4rlhL8rfrdEsQw5ApZxrA8kYZVMh
 FmBRKAa6wos25moTlMKpCWzTH84+WO5+ziCTsTUZASAToz3RdunTD+vQcHj0GqNTPAHK63sf
 bAB2I0BslZkXkY1RLb/YhuA6E7JyEd2pilZOrIuBGl/5q2qSakgnAVFWFBR/DO27JuAksYnq
 +aH8vI0xGvwn75KqSk4UzAkDzWSmO4ZHuahKtQgZNsMYV+PGayRBX9b9zbldzopoLBdqHc4n
 jQARAQABwsF8BBgBCgAmAhsMFiEEqUDUNJksLo6ZED1QIk+n58yCpmQFAmfIHFQFCRYU6J8A
 CgkQIk+n58yCpmS2PA//bqN1LfcotmArgElsa+0EGZSQlYgK48pm8WAeTXTngudP9IJ4SuKY
 HR5RNjHcBeqN+Me0zxRqYzRb8nGanHEkDyf4Im8DQM8d6vbyU+FcPmG4skud4kgS1zMHnlVd
 SXfSIwKC/hKgdHG8aBV7545Lz9X6Iohea+94wneD0aw/hqF+QWewGZhWJriWAZtvEkzNjQOi
 4U9F/trLten/x7bpphDSnDMKJtITbtzATT1Dq7o7VpIUK1nCTQALMuMjKCdi8OdU/+V+R3O4
 0PXWvX8qrvqYapVbZ+9KqT74FsuB0Ya9uXwgBF2Q6cRuETZk5vqaqKxzqoQZCO8AOz/58j6O
 2RHNy/mZEN+7tJ5Tsq42zVJ4jxsT8b9YplavCMsnBgDeRWhcbYhCyttoL7nYISyWg4kQYZ/P
 wIV3OuNv2f8iKYsxNsRuClOAF82+gvqOy1/1pprFjy8uo2pkoOrb63aOP3vO5VHnRKgra6dq
 NcaZ+c6J4H+nEJGi2SkHAUJz5oBzuThvPudLvPA/SK8sKoM01IRxSihev/S/5WLazXB1PGem
 OCbvzC1IjWJJraxiDJ5IygokapUa2RP7+WBR22skQ3SSl6G107QgWKSyTOGWEaRmV53vxQLV
 jXuCmzSSasTL60zq5yGrT4/DYQVSNEUiUbG4pYekxJujNeEDkUlky0Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C7EA214000C
X-Rspam-User:
X-Stat-Signature: h54gpyjxm8xf9419q4mcb46earsajoof
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797187053-711793
X-HE-Meta: U2FsdGVkX1/ZAXhJe4FFhq57fWeucx/NfW+IGKe7TuoiHQHHlcJshbuCtyrNowBcvCPPylbE4/sdIXUpxB5P3NmgbPM9xM+bjS9G4m6D9/GqxFqFtliW+V1YjC391FhiRS966cqPOjgfKxo6wK5GadQzmulon5l9cHMrDG5NOTTRK3zonoJyrr9vqO40qi/zboGUiqu9M3FZ+clVMnkjYjC4jayeL7GLrNW3HGOahMOfdKmLv4OTelWfjsEsmHE5kqfnfr3TOPT/sQCFGYkwrldWxy46ZpTwZ/skQnrdxwo26PzKxhbwkfP/uFKc8Hayh4aVdUzQlQ3bVHG+gyB/r4Y7A4viBPHocr0zzW+8xby+TAJ05naCJYdJ3RU/BqnQPe1/Z5fezDLT16gw2mL5PHV7NA7H4SmOtu901Z45/X5xdpRagZbZOgTMaI5kfukc16pyqKZ3EeF4ujZR3Rc/LmZZ5oRkgaIdtf1B53E7V/B78RVMieRGTAOGJNMPKP3kfo0YQhsWu9uwKnBHrO6Et8TgBzPNIY9hYtxbDVjy+AWfa4YMvgwjc5suKXXXxEDNc73H/GGD18nF0LwPBnewlpGI0oKIsfpE69Vr7iqSvkHC45WURYX2ju3XvjAJm4wtG+gC7Uzjcbfevbdt6uSqhfah2elwgniMfdG6eCoTJr+roQtFpQ6TDIAUs+nTPCBHiZ5/45g2CRYX0b2Lf60R83ja+fQUd3cZu0XDJHZljszH1cuZw5l4FHWE8US25VIDQxxHKXEAYWsYLA7SoOYdY6ndpvzAOR0YStDZYzhbytZPls9hD1NAv46Dsz93iO3Po+VgYMAaYHMfsL4Ow5skyOCOpJ8V4tEIe6rJaGlOTz+pTwRHi8Gvq2oKwK18CQPcxsTz7nznauDJYHZlSdo4CF5kXq1CsVnJyOBIh9aHJ6X7XzTKECaYIWZX4M4jazUyJXY2hrRejxrRs6DlYzj
 sBN/aDSC
 QeBlrGGx8M+duhSDOXBPThRwF5VB1rCklF1CtX+IfBBMjw3Bl9gCQVWsAOQt3uDf+k/KzJ0PC+iZQDbzudW1tzvJqikExWzncMmVpWNam235XOozMcxFf/3oteGIWwMeg06PuW6/PB/Kb80JfZc9dnwXQlkXumXCCO3NP7dH/DCr3DJrp1QBgHfH1AlCgjlmP/V7gTEIbCRrpDGUFVdlAtMMa9slC2lYqxPi3iN9dV7Of/W/AuBDE4c/kPbpUjvt2UkLxiz7bvE1WMWTOC9k21lZCFCERfD4NwVjak4bQLxOcDPEDml3TjqA8AeqvzTdWA3SLEl7ZfQsVv3gqVRBH1U4l0zaAyMHqQffy3yDxZrk409TghpMxlD6lHWIyD6EAau0RaTWyn9MndrENJ+c2wW4RFF1YI58o1WbLhCzJuHp2aCvYDM1LgfS8Prj9xriJwrmlr9OiI4TmZu4H74k6oMm2bQrmXMTktR9b7KYsUpoPVuzsSsYP25fJ/S8afXpwvYahwMuFnFmWJtLSyEy/aXiboVDWSqbqzCtFrwlIEqHbxwcYCzmOyzgs/ZHqeOJ/UZmW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

please pull the latest page allocator updates from:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git tags/page_alloc-for-7.5

Due to the firefighting mode, there are no new features, only fixes, with
some functional improvements to existing features (defrag_mode). The more
notable ones are summarized below.

Thanks,
Vlastimil

======================================

- Fixes for making sure set_page_refcounted() has a release semantic and is
  used whenever a newly visible page is prepared. (David Hildenbrand, Chris
  Mason)

- Improvements for defrag_mode handling and ALLOC_NOFRAGMENT in general, so
  that fragmentation is better avoided (Kiryl Shutsemau)

- Kswapd fixes and cleanups (Joshua Hahn)

- Fixes for various corner case situations found by LLM (Chris Mason, Vlastimil
  Babka)

----------------------------------------------------------------

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git tags/page_alloc-for-7.5

for you to fetch changes up to c9a12dcb8c95dad20556dc8fd0bac97e99c3afef:

  Merge branch 'page_alloc/for-7.5/ai-hotfixes' into page_alloc/for-next (2026-12-12 16:37:44 +0100)

----------------------------------------------------------------
page allocator changes for 7.5

----------------------------------------------------------------
Chris Mason (3):
      mm/compaction: call set_page_refcounted() after preparing the new page
      mm/page_alloc: uncharge non-compound pages before put
      mm/page_alloc: handle zone pageset allocation failure

David Hildenbrand (Arm) (4):
      alloc_tag: handle a NULL tag in alloc_tag_set_inaccurate()
      mm: use release semantics in set_page_refcounted()
      mm/page_alloc: call set_page_refcounted() after preparing the split pages
      mm/memremap: call set_page_refcounted() after preparing the new page

Hui Zhu (1):
      mm/compaction: annotate data race for zone->free_area[order].nr_free

Joshua Hahn (3):
      mm/page_alloc: only skip kswapd nodes below their kswapd watermark
      mm/page_alloc: move the kswapd node skip check into a helper
      mm/vmscan: consolidate promo vs. high watermark checks

Kiryl Shutsemau (Meta) (8):
      mm: page_alloc: add a watermark check that knows the migratetype
      mm: page_alloc: make the high-order watermark check honour ALLOC_NOFRAGMENT
      mm: vmscan: tell direct reclaim the allocation is ALLOC_NOFRAGMENT
      mm/compaction: do not skip the free scanner's periodic lock drop
      mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
      mm: page_alloc: move change_pageblock_range() up
      mm: page_alloc: convert a whole block taken by compaction_capture()
      mm: page_alloc: add no_partial_pageblock_steal()

Nilay Vaish (1):
      mm/page_owner: fix double decrement of stack count on unpoison

Oscar Alejandro Sánchez Lucero (1):
      mm/page_reporting: document @order parameter in page_reporting_notify_free()

Qi Wu (1):
      mm: page_alloc: do not capture HIGHATOMIC pages

Shivank Garg (1):
      mm/page_ext: remove unused page_ext_iter_get()

Vlastimil Babka (SUSE) (6):
      mm, page_alloc: use ac.highest_zoneidx in bulk alloc watermark check
      mm, page_alloc: honour defrag_mode in the bulk allocation
      mm, page_alloc: honour PF_MEMALLOC_PIN in alloc_contig_frozen_pages()
      Merge branch 'page_alloc/for-7.5/defrag_mode' into page_alloc/for-next
      Merge branch 'page_alloc/for-7.5/refcount-release' into page_alloc/for-next
      Merge branch 'page_alloc/for-7.5/ai-hotfixes' into page_alloc/for-next

Zhu Jun (2):
      tools/mm: Preserve the final page owner record at EOF
      tools/mm: Report page_owner_sort output errors

Zi Yan (1):
      mm/page_alloc: more checks for alloc_contig_frozen_range() with __GFP_COMP

 include/linux/alloc_tag.h  |   3 +-
 include/linux/mmzone.h     |   3 -
 include/linux/page_ext.h   |  11 ---
 mm/compaction.c            |  43 ++++++---
 mm/internal.h              |  15 ++-
 mm/memory_hotplug.c        |  20 ++--
 mm/memremap.c              |   4 +-
 mm/page_alloc.c            | 224 +++++++++++++++++++++++++++++++++------------
 mm/page_alloc.h            |  32 +++++++
 mm/page_owner.c            |  12 ++-
 mm/page_reporting.h        |   1 +
 mm/vmscan.c                |  35 ++++---
 tools/mm/page_owner_sort.c |   8 ++
 13 files changed, 294 insertions(+), 117 deletions(-)

