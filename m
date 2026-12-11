Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D670E606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hRaK5e1b
Received: by kanga.kvack.org (Postfix)
	id 5BCF46B05FD; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F1D26B05FE; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F7176B0600; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BDF686B05FD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B4DFE160987
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:33 +0000 (UTC)
X-FDA: 85532731746.10.5C2C844
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf03.hostedemail.com (Postfix) with ESMTP id DB46920015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hRaK5e1b;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 32lIcawUKCFE8C7B1z77z4x.v75416DG-553Etv3.7Az@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=32lIcawUKCFE8C7B1z77z4x.v75416DG-553Etv3.7Az@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018332;
	b=nmyZH+wWrBy6pqN55Pzp/jn2gFJORYFdnvyPOInSFKmqHmUDSfosftAinx2E5D8P0aS2Ha
	DYEvkjtV3aAgXMg77Op9UCo5DPVSpSqYEi3XamOYy9k74+A2MlssMGE/EB9quA/9FM5WYQ
	lzvpQJotczNX/flaFprKFUPJAogUiIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
	b=Xl3oEcQUAzBWps3BwmvaZhqnEuCsCASRnMXC5vjThEV2m0aIi//roNxX7c7J+ziDaEnOBN
	q2KH7z7285YE1yo54hd7LIM71RJRVc+SodDi9ZgNlzyL13kx0IUN5AcIFwXxtVelzP38Va
	9d3di8roFGx3XGLQtzk+MXgLXoJ9RsM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hRaK5e1b;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 32lIcawUKCFE8C7B1z77z4x.v75416DG-553Etv3.7Az@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=32lIcawUKCFE8C7B1z77z4x.v75416DG-553Etv3.7Az@flex--ptosi.bounces.google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c558b447cdaso77308966b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018330; x=1797623130; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
        b=hRaK5e1bvkMY5hY3H4X3mYK1yHcnbpxlF5OqfJjd0xsiLXmgwpee9YSPe60UlS7L5i
         HE4QtTSDmO9uajhieT2u8qtvg7A0TvTTV3hXlvBA0J4Hqn5/BIiDfslPVvMUmMBpmkTO
         9/pGZjq7NvXcCKBNKX0r8kgFOzk1kkmVLsOetX/hK3y6arK/djPss9OjLonsjf7wLb62
         uI1XNvG0yrOMoo9ugf+FArC4Nryrt1D7tba90f33izn87AWl4otcsjquqeJaBxfPbVW+
         I40dZZgI6BlVfSlTRiahxofrXTg4mtTx/V3dSXSd0rxBs16qUybjegudpiDGUl42oCD/
         jx2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018330; x=1797623130;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
        b=AL0DwdYm7Xnf+Uc20he8OkiQIy534dYjzfPqjc/y5pVboe51vB1nIRuAVqvBBwEiOe
         wcOS8TJoEQ/6pJs01ZhvAUzm67SALbV3LCBp7mX8IGcO3eYGEROXcmp49RRo0duZQ3Y4
         xjNHI1mXimcsUREM+o1UvuU67MkDlLfSl47CAWCerMNxSNMl7OWL7nVXj7XWNh2S14SH
         /0NR2IRlkcYe5o1xBTb0nutFkTzTl+O6RacVVozi24Tov0lFR/J+UwDVcPB8N2d1nZVC
         eiOIOZYIqrHohrLzEUj70/SY4jWZXGUThCtslkO+QsYXHC5Nz1tUwA4SCTnnjkLdoRSf
         G0bQ==
X-Forwarded-Encrypted: i=1; AL+hErF//bP+d7Vnh/wrDJt12swjDCfHgtoQSMsABHLoOmZ3jpurYef3xFBXvJXxsdCr+yVIbEMI/mnEvg==@kvack.org
X-Gm-Message-State: APuU4Z+vnoMbUKyxRcwh+8AL8sSBIia5+LKeJhhbsnN7/c57sWFIz3lP
	lhzD698JEDpMgJ7mf5/yRUtNzzw69envTwDh5mhO9bog3ETzfgVIIC/5MwX2LJxygkuhmiBy7tg
	+xg==
X-Received: from ejbhg24.prod.google.com ([2002:a17:906:f358:b0:c54:58b9:3ce4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b24:b0:c52:bd88:642d
 with SMTP id a640c23a62f3a-c55d1155016mr300328266b.22.1797018330146; Fri, 11
 Dec 2026 11:45:30 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:11 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-2-7503207c0d31@google.com>
Subject: [PATCH 2/4] mm: Introduce vma_can_zero_tags() abstraction
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DB46920015
X-Stat-Signature: yzo3igm8kug5oye7poycac7io7wx67ad
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797018331-194728
X-HE-Meta: U2FsdGVkX18vMmOrUA4txmxAf9qODpgiN/MZTP+Y5py6jdEPLWkUcFrCdBRCbboXCz/96N+LkQmLhZ1kjwMRMSbLJLK90p9TFsGtoHqe6X+9Mr0toSh791Bj7gc3EfhMoVDybpWqqLDwZffvNl5JWOLXYcev8WzNKdNbYBZ5O0CsNEwhoMgnk+fCNmC0MYr9o6DSE+Ehf/vtbpMzu9tUAbZ9r+1dYN9oQovsneacBEC5wi8GgZOTqdUif16f0uZwQHuHDQmC2WIA9Gb6OlPyDCNsgryp9HQ6NMgx6SNhtZojUafdhokLODrFSGChxjK5PMOynt7zLxyWqFw0CwZCKCSC8PU9VUOQgv+jzsi4rStp2qDUzfGlpU1IwaeH/ELu3Jxit/WHbFzxUE6b06+rQp63yA5Yesu57BoRs1eIApl3uMy946LLDlqp+EhbvJsckrnr0iDASx3AiVdFqH/+f5EiXKer+CvArx0I+AiAhrlHMfqaKhPKPnzEuSWTfnRfca5CkcUQ5YX0deArBmneOTMYXo/94LLig0+DYbx/iL+o90hpaQ+Smus7uMpzTTf/VtihXtPznyovQJCiwL1cmqb0v/Kfi+KtUrnzZMit5p25W0iwWg91SN5z71oHKx9wuY/s13wKJI5JaoNBbpnj/k/wK1ny0gXSbYr4+tRdBwhyMqYezTcXhc1V0Y436/Sa0V74JpKREapY+nScG9RquPi1S4USmqdZCbMkY7j7SQn2Y3Twsoge8jmxer84ptHxEDvfxDDjFL4do65TXOvySrWyot3LNBX9kkZdO4OcWKwmICJLQ52k3Hy5KWmXdMyRB7sCPCI1kdKQ5ct+GXzmb1wNjjeigp9ClizPplgSVSHDraa8lImzg/2YiduikETUw9NlYASRyzy3J+rgNRh1KpYhDzVM5vuz+agh1d/s+yaAkfbd8DivXJDXPCIPT8NiECYR2N/Y4kZf6IphLOl
 K7j5zfoO
 qUilHDQZIYPzqTiQLzoW82uHHMLLJG5kTlHhDdoAe/rEdkcN53hGJnlHanSGhebYmD241I2q/NvTebBtFRKK4gwRSnMJOv3OS4GSwMYZ2FUVj07A6qdk6zhkc1xZ7EE4CvkeQbU+iaH7TMNn0cMZz6KhgM0d4pjoUzeg2Gwwnp4+sFjxiL3q4f0aPx50r7J4t6hCRiOFcNIln4Qa0oeQSpBhx1msXl0TAHhvnalMn2iSVML+gWi+z771KPT0xyzHA/vEl4uIPwdVR1hid762PcAtwfZWxUjDjQOcvsc0k4RisWV0m/oSZl68T52BEp94Fz7E6b2lsfEJVEJLqdbe6X2iEJ0o77Jlj5RpO44Xeq51Cyb638INmrWmqDyKK0pz8SLGORgDBDivO/W9Lj3YRbeNUDRbPG/Q13aAl/w7G88BzuOqM62kWUnCKgPU9tmddAwS/H8FWF9Ty16sm9LmP/jGBSnWiKLOdVzoBgL8ygwywazLTw24VOwoPEaQ7RbpmV4ZejEx2eGAOUzfmuM+Rk4SsZgFuqlb0T9TD89fl1t0CXiCwYEbDieEsPijZH0jOM4ZiVxIBcGeZWkDO/AhJ3gEBw/ZxyEff43Mzkt2aVqmfqgutEr3CGzuye1WbASaxTr9PbmK94wBnozpph0CdQ4mPDmVHjW1dALZSwkKydgoxyALC/rcL4owgdB9l3z9jwzEAZoNvoPKiQoVLShHkL5zP3Y/PKbRq+EseJVSEvWudOOepT7J/6jEHO5PyNxliJH9GFoDsLKJXkiiO0CQfP6OeMs2z41mvHYGqIwcU/HZAwuDmpRkEoMzFmoUjaR9bXVjkBu46Blp+8LE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, vma_alloc_zeroed_movable_folio() passes __GFP_ZEROTAGS to the
page allocator for VMAs mapped with PROT_MTE, so that post_alloc_hook()
zeroes the allocation tags of the page along with its data. This is
faster than zeroing the data at allocation and then the tags later.

Unfortunately, all other mm paths still use the 2-pass approach and
result in suboptimal clearing of Normal Tagged Memory page ranges on
arm64. Since those are arch-agnostic code, they shouldn't directly test
VM_MTE like vma_alloc_zeroed_movable_folio() does.

Therefore, introduce a helper that abstracts away MTE but carries the
concept of "tags" and the idea that those can be cleared along the data
of the tagged pages, so that shared code can call it in future changes.

Default to an inline 'false' (since '& VM_MTE' is '& 0' on non-arm64),
letting the compiler optimize it out when building for other archs.

For now, use it in the only part which clears tags on allocation, the
aforementioned vma_alloc_zeroed_movable_folio(); no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/mm/fault.c | 2 +-
 include/linux/mm.h    | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..efe8aa5fcbdf 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1051,7 +1051,7 @@ struct folio *vma_alloc_zeroed_movable_folio(struct v=
m_area_struct *vma,
 	 * point of allocation and page zeroing as this is usually faster than
 	 * separate DC ZVA and STGM.
 	 */
-	if (vma->vm_flags & VM_MTE)
+	if (vma_can_zero_tags(vma))
 		flags |=3D __GFP_ZEROTAGS;
=20
 	return vma_alloc_folio(flags, 0, vma, vaddr);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index c7d4128102da..e61bec947e33 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1601,6 +1601,12 @@ static inline bool vma_is_accessible(const struct vm=
_area_struct *vma)
 	return vma->vm_flags & VM_ACCESS_FLAGS;
 }
=20
+/* Indicate if the VMA supports its tags being zeroed during allocation. *=
/
+static inline bool vma_can_zero_tags(const struct vm_area_struct *vma)
+{
+	return vma->vm_flags & VM_MTE;
+}
+
 static inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);

--=20
2.56.1.987.g2ec0ab4260-goog


