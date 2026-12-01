Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABE5E606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOx564Nz
Received: by kanga.kvack.org (Postfix)
	id 91EB86B05C1; Mon, 30 Nov 2026 23:56:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A9216B05C2; Mon, 30 Nov 2026 23:56:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 721DF6B05C3; Mon, 30 Nov 2026 23:56:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3A4B16B05C1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:32 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3C2271C47F2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:31 +0000 (UTC)
X-FDA: 85494203382.27.F120EE9
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf22.hostedemail.com (Postfix) with ESMTP id D7542C0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:28 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LOx564Nz;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100989;
	b=zWz4+W0vfwSpOEoa8nxMPtOSaAcHa2L++GabPS9Li/yz/rddcu9lKZyd1frTJAOAOtAIn6
	acGo1Ebrk6suVVv6kJANOBKlKN8qSqIIt0zWzGp31e4B9nDH/0TYtButfoU/qEHo2O4zk2
	fxQb60fKpx1DcMK9Z1h2/S28/l0HVXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l9s4u/w158L5rE/R90VfTQRsX/eto/UX5fDHEHQ431A=;
	b=h81eQTJMllDJ1qedKb++Eq4M+RaahkrFmXLLD0yKiD8o2VQYH/6+T8w7xzK/oetOH0+1d+
	C7rHy4cXP7ZOgkN+c+lOBXecsM3s9w6sn/xRVhpjmAZTFvj2AJytRjs46DsQafnYBdeLWh
	fgZJA3txPEhpaCWw4XHWtRd2CN7TXCM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LOx564Nz;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf22.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l9s4u/w158L5rE/R90VfTQRsX/eto/UX5fDHEHQ431A=;
	b=LOx564NzG67k6M/il2DCqvRkSzv0QGLCvhhNozRrMULyCMOxzqfZP3P0p0ygaN4mn4UeAA
	Matg7HOxCuECG/+vUBU5o1y8fO9IumSUHtk0AnjifvA6nxYMYq6q/b8+R8ekwuq9OJ3n9M
	TAvTQmNwXQHzGY9Z658x5G359SGGT9w=
X-MC-Rep: binary re single
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-Ewx4NVI_Ou6lIB6c3EqT1g-1; Tue, 1 Dec 2026 04:56:26 +0000
X-MC-Unique: Ewx4NVI_Ou6lIB6c3EqT1g-1
X-Mimecast-MFC-AGG-ID: Ewx4NVI_Ou6lIB6c3EqT1g_1796100985
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c161d05adfso3777358e87.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100984; x=1796705784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l9s4u/w158L5rE/R90VfTQRsX/eto/UX5fDHEHQ431A=;
        b=RP0VAE6FKXgWnGPlvg2aShDSkcaP8c1jF01ScRQ584SCFMnl1p6Z9ooXnCFRZJ3Bw8
         PN2Xxoqodyu659HRFUwA266xL23IJw/UAgecWNqG3oadUaMpcCIB4z/1zWnfXbJE/BvX
         xmt68waCszSvWgX1XwPvztRq27qyyqpAqPTaMjwR2V1OfPCuEfTNvGBb3WqRgVX8TC9D
         TX5i5c9q1F2eud8FGKIy/C87V2ONXLs/uug8OyzfeQHuyjSuXzTpMBiiv3ZNgkv9VQ43
         sr90fazLJnsm/9cbQkH6cj26ZZ91YBe7o+uMDxAjAltvfNy+anoHKphG5xhkhv7cuZ08
         ty2A==
X-Gm-Message-State: APuU4Z+81pcUtJS/PMVb4cBLqXRIKYnnnN42SCzDU/FWhRsiQjsOIDbo
	LwP0nAyrud5Y/ty1FgDb4xrx/TAt+9HAvC6jtixbwiGa3MMyMB3VfFWctueDqxUWsDwjND6HV0r
	Wc3Vd19QqsW7MD/UzLuKNRpACc8C7TBep49tSmzkObq1ph66ktmK6G1WZTWeoEOLOXAcFt3GSZh
	JkvejERKEkSaGR+DHvvHusCEoepPfBsu/Ckw22Yw==
X-Gm-Gg: AZFdTZfuXSsFgrPRS8xC5Zce1NI1XzBe5XMb0Ky57A7gl5ocd7DB1QiyWYNwsdAS+me
	3J18LJSK4rM1KtiNLZKrJ1r0pFxlwJ3qU1qhtCAN1isqMGCiUnv3uKZh8Ee4gH99TOas22xwZS/
	K3x9EA1HvvaZbUH8CUS8wbsK6/FsF6ohgzdWc5VB2xJEWYjgOybPIQaNpyFrUOhBFF+XFc42xyi
	kp4OIxx31s+qrnPScdQVFbh2mfGgwAb5lCJbbP08gwFYHzzQQQd/shWVsKgvYabfONrONGFIhOI
	5xWkk0VxwG3mMiZzL0LKgig2sPw2ySEbVmp/jrANb8mbiShXjXrAPs4Z154FYGRSZc9bXn60YYP
	aszgFdlFpiP0ttViVtbFY7sE6X+LNK+6oAvWh6hRQx95vUmEGDyteNdnfP4dYj5kHvzePbg==
X-Received: by 2002:a05:6512:3d27:b0:5bf:c2fa:3261 with SMTP id 2adb3069b0e04-5c1bc8507bbmr10663506e87.62.1796100984475;
        Mon, 30 Nov 2026 20:56:24 -0800 (PST)
X-Received: by 2002:a05:6512:3d27:b0:5bf:c2fa:3261 with SMTP id 2adb3069b0e04-5c1bc8507bbmr10663478e87.62.1796100983889;
        Mon, 30 Nov 2026 20:56:23 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:20 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v18 11/14] Documentation/mm/hmm: document migration through hmm_range_fault()
Date: Tue,  1 Dec 2026 06:55:28 +0200
Message-ID: <20261201045531.3622535-12-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ij8Gy2lKoZ-kFJzQvjMGJCiKp2vZX-ikD22AomnWufg_1796100985
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: D7542C0003
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: aubxpxx9umd55d84stkzqo918jzskpph
X-HE-Tag: 1796100988-160485
X-HE-Meta: U2FsdGVkX1+276OQMRjJW5/1qRP4G9+SgFk8pmnd3MTcwZ9Mdw+Yl0YtHubabO8DOkiA10h6zMSiGdZcFdYdRBCja3XEpyHwPG5S8acamMSHT2v5PqX3UftR/rlqVZFNLA8udel+lEhf829BNfuuWg0ZFVzw7g2lBCeU22cK+vl3SpQy3XUyOLF/+A9wKgBz2sXWls7+jJzfv1fDEVyl0dEGsOz/ehPyK2tR0Ybe5VXMSGsTLeivp3AYWtauzh1x2yqvtHx0H3w21AYTpsuHyGawzuZOR83ktb9Z4TS7JV2AHnPH4tv0ziRsIyN1NFicCb+VMlTYAJG+o/4h4H7LkNYf+wVZldltgJvSziAApVvlf47VS3gsUMlHJAqiD048QZvVx1hZz2Aj1GENSpBLEc318glFhrZ3/W3Ngaby9wnUNncmnGiqzswxRK5n1usERgU7mIWU3+AynQ1mV8n8PcRAmQBOg076IDJN0r/ZIOZxKmtU9x08n6J+VmmehFeCeqmU891Ck7r2Lu+Y9INMt8q7o+5JnH/+TN3Sy44o1k0v2EsrHle3meui3Oo2T+/OuEOJvXnXGhfTL+TDq9JWN1TdNl5FX6677Ypj1pQWkLrVZRlAA8uppl2Ygh694uRTMbEUjURmMSsgHfjlHIKdsI1NjO/KL//FvWc+/mTkloPqFrp604u5O9AFKJhQbyw3vBpZjDrMNxa11boSiArsL9zOMU9b6j9XDUFiOPOOmBojgDVfuf7bJLjt4MTJ1GZcgGFqczs6wtrS8pMW22m2cS+s+9DIrxWbC8e6r4wsL5165lsEvORwmagscqKVwe51G3JhkWlnBjKzgvAOsXmuUsWC4g6zntOlgj0nOsTGt+tdkC986NeGHpgl8IKoyPOy204plMQPkWBUuDUkzlww6Rfk3cnt/izjR7/du2w0xDRs/ABYM/4IDap1mw3opGswvbTUEioSVcces4FMGbv
 XflTCzfM
 zrfTAuWSPc+NzM6+Fr2qNQBe/xBNxUixvFzGPDJSxHt/4Rm/kbK3+Vv9PsHd7h1pJQx7dwOkigsMhh7+mOa+VJambHGv4EKfNggXTUWa0Gaqy7EuHF9NpTz3UKNMPPs5HTkUQNS4jU3fwalktyk+NtzjIa/BOB9UWgGl70X5aC8jJ0wuMNwX6ZpzzehFVN5ueNi8hcIqBG+pC8SvQ2hDteqvYAf5sq+gnLpWOHgoWkG78L0wLV3fuWrqKG3QX/G17M1cYyUGmFV1MfPFGKOOWQ407y+kZjefFGxUqC6HREDpYmG99XDF1xvlC0JYmZU9oqKIEDQSKzBK8Gy0jw1gY+fIpF1EIeNvSzZ1oXRKkBvJCi8Y6ZcmYQUoGjgkHdJHEUgzdf9bj8Z/ROY9nS7EiWz/+/Jp/VmkKhWarVxOx4tIo3iKF+6rf77FHlbxrgq6c23Pp1UIoJMifucvijAGiTJdgnu5n05GE7ARbKZnNop/2nyVIdnvjL9BmJ/Ab9DjZnb9zVy4lkE+6PTvBYa6e1nOlF1gpOZawVnWop5NXMdTMplqmh98ZRen6TpJ2X5N4fh0vp2hZd8nmYVAg/1khMUoidrZSUx3jkvgSJeTtj+q8IklDY4jRU58sHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

With this series migrate_vma_setup() collects through the
hmm_range_fault() page table walk, and drivers can collect directly
from hmm_range_fault() for migrate on fault. Update hmm.rst to match:

Describe the two new MIGRATE_VMA_FAULT / MIGRATE_VMA_WRITE flags of
migrate_vma_setup(), what is collected without them, and that a failed
fault aborts the whole range.

Correct the lock_page() wording: collection only trylocks the pages,
and a page that can't be locked is not migrated. Note that
migrate_vma_setup() now uses the hmm_range_fault() walk.

Add a section on driving the migration collection phase directly from
hmm_range_fault() via HMM_PFN_REQ_MIGRATE and migrate_hmm_range_setup():
the range and notifier requirements, how collected entries and holes are
marked, rollback, the mmu_interval_read_retry() duty, best effort
collection (shared pages aren't collected when faulting), the rule not
to hold locks across the call that the driver takes again before
finalizing, and the abort contract.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 Documentation/mm/hmm.rst | 123 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 121 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/hmm.rst b/Documentation/mm/hmm.rst
index fc1b8dc19825..1ba7086ca888 100644
--- a/Documentation/mm/hmm.rst
+++ b/Documentation/mm/hmm.rst
@@ -348,6 +348,33 @@ between device driver specific code and shared common code:
    Currently only anonymous private VMA ranges can be migrated to or from
    system memory and device private memory.
 
+   By default nothing is faulted in: present pages are collected, empty
+   entries of anonymous vmas are collected as holes to be filled with new
+   pages, and pages that are not present (swapped out, or another device's
+   private pages) are skipped. Two additional flags ask migrate_vma_setup()
+   to fault in such pages first:
+
+   * ``MIGRATE_VMA_FAULT`` faults in missing pages with read access.
+   * ``MIGRATE_VMA_WRITE`` faults in missing pages with write access
+     (implies faulting), breaking any sharing first, so the device gets an
+     exclusive writable copy.
+
+   When faulting, pages shared with other processes (e.g. after fork) are
+   only collected once a write fault has given this process its own copy:
+   with ``MIGRATE_VMA_FAULT`` alone they stay in place. Device private pages
+   owned by ``args->pgmap_owner`` are never faulted, so a write fault doesn't
+   unshare them either. The faults are those the CPU would take, so empty
+   anonymous entries get system pages that are then copied, instead of being
+   collected as holes.
+
+   With either flag, a fault that fails aborts the whole range: the partial
+   collection is undone, ``args->src`` is cleared, ``args->cpages`` and
+   ``args->npages`` are zero, and migrate_vma_setup() returns the error
+   (for example ``-EFAULT`` or ``-ENOMEM``). Pages that just can't be
+   collected don't abort the range. The ``MMU_NOTIFY_MIGRATE`` invalidation
+   described below is then ended around each fault and reopened over the
+   rest of the range.
+
    One of the first steps migrate_vma_setup() does is to invalidate other
    device's MMUs with the ``mmu_notifier_invalidate_range_start()`` and
    ``mmu_notifier_invalidate_range_end()`` calls around the page table
@@ -364,11 +391,14 @@ between device driver specific code and shared common code:
    entry results in a valid "zero" PFN stored in the ``args->src`` array.
    This lets the driver allocate device private memory and clear it instead
    of copying a page of zeros. Valid PTE entries to system memory or
-   device private struct pages will be locked with ``lock_page()``, isolated
+   device private struct pages will be locked (only trylocked: a page that
+   can't be locked is not migrated), isolated
    from the LRU (if system memory since device private pages are not on
    the LRU), unmapped from the process, and a special migration PTE is
    inserted in place of the original PTE.
-   migrate_vma_setup() also clears the ``args->dst`` array.
+   migrate_vma_setup() also clears the ``args->dst`` array. It does all of
+   this through the hmm_range_fault() page table walk, see "Migration
+   collection through hmm_range_fault()" below.
 
 3. The device driver allocates destination pages and copies source pages to
    destination pages.
@@ -427,6 +457,95 @@ between device driver specific code and shared common code:
 
    The lock can now be released.
 
+Migration collection through hmm_range_fault()
+==============================================
+
+The collection phase of migration (steps 1 and 2 above) can also be driven by
+hmm_range_fault() directly, sharing its page table walk. This lets a driver
+fault in and collect a range for migration in one walk, which is useful for
+migrate on fault.
+
+To do so, the driver sets ``HMM_PFN_REQ_MIGRATE`` in ``range->default_flags``
+and points ``range->migrate`` at a ``struct migrate_vma`` it has filled in
+(``flags``, ``src``, ``dst``, ``pgmap_owner``; ``src``, ``dst`` and
+``range->hmm_pfns`` have one entry per page of the range). ``range->notifier``
+must be set and ``range->notifier_seq`` must come from
+mmu_interval_read_begin(); hmm_range_fault() fills in ``migrate->vma``,
+``start`` and ``end``. ``migrate->flags`` needs at least one
+``MIGRATE_VMA_SELECT_*`` bit. The range must lie within a single vma, otherwise
+``-ERANGE`` is returned (``-EFAULT`` if it starts in a hole); vmas
+migrate_vma_setup() doesn't handle (not mm backed, hugetlb, DAX, shadow stack)
+get ``-EINVAL``.
+
+The mmap_read_lock() has to be held for the whole migration, since the vma
+must stay stable. hmm_range_fault_unlocked_timeout() can't be used: it fails
+without collecting anything (don't call migrate_hmm_range_setup() after it).
+
+Usually ``HMM_PFN_REQ_FAULT`` (and ``HMM_PFN_REQ_WRITE``) is set as well, so
+missing pages are faulted in before being collected. ``MIGRATE_VMA_FAULT`` and
+``MIGRATE_VMA_WRITE`` in ``migrate->flags`` have no effect here: only
+migrate_vma_setup() reads them.
+
+Migration requests come only from ``range->default_flags``:
+``range->pfn_flags_mask`` must be 0 and ``range->dev_private_owner`` must
+equal ``migrate->pgmap_owner``. ``range->hmm_pfns`` is cleared at the start of
+hmm_range_fault(), so per-pfn input, including ``HMM_PFN_INOUT_FLAGS`` such as
+``HMM_PFN_DMA_MAPPED``, is not preserved across a migrating call.
+
+hmm_range_fault() collects the entries the same way migrate_vma_setup() does,
+taking a folio reference, locking it and installing a migration PTE. Collected
+pages are marked with ``HMM_PFN_VALID | HMM_PFN_MIGRATE`` in
+``range->hmm_pfns``. When a large folio is collected whole, only its first
+entry is marked, with ``HMM_PFN_COMPOUND`` added, and the following entries are
+0, as with ``MIGRATE_PFN_COMPOUND`` in ``migrate->src``. An entry with
+``HMM_PFN_MIGRATE`` but without ``HMM_PFN_VALID`` is a collected hole (empty or
+zero page) that the driver may fill with a new page. If the page tables change
+while locks are dropped, entries collected earlier are rolled back when the
+walk visits them again; entries it doesn't revisit stay collected and are
+released by migrate_vma_pages() and migrate_vma_finalize().
+
+The ``MMU_NOTIFY_MIGRATE`` invalidation covering the collected range is ended
+while hmm_range_fault() faults pages in. As with any hmm_range_fault() use, the
+driver must check mmu_interval_read_retry() under its own lock before mapping
+the destination pages on the device, and abort the migration if it reports a
+change.
+
+Collection is best effort when migrating: a folio that can't be locked is left
+as reported, and if a large folio can't be locked for splitting or can't be
+split, the rest of its pmd range is not walked further (not faulted or
+collected), as migrate_vma_setup() does, even with ``HMM_PFN_REQ_FAULT``.
+Entries under another migration are left 0, since waiting for them while
+holding collected folios could deadlock. For the same reason, when faulting,
+only pages mapped by this process alone are collected: a page shared with other
+processes (after fork, or KSM) is left as reported. A write fault gives this
+process its own copy first, so this only leaves shared pages in place for read
+faults. That is the price of faulting in the same walk. Drivers check
+``HMM_PFN_MIGRATE`` (and ``HMM_PFN_VALID``, see above) per entry.
+
+Faults by other tasks on collected pages wait until the migration is finalized.
+The driver must therefore not hold locks across a migrating hmm_range_fault()
+call that it takes again before migrate_vma_finalize().
+
+After hmm_range_fault() returns, the driver calls::
+
+    void migrate_hmm_range_setup(struct hmm_range *range);
+
+to translate ``range->hmm_pfns`` into ``migrate->src[]`` (``migrate->dst[]`` is
+zeroed), initialize ``migrate->cpages`` and ``migrate->npages``, and unmap the
+collected pages as migrate_vma_setup() does (migrate_vma_unmap()). From here on
+the ``range->migrate`` struct is ready for the rest of the flow (steps 3
+onwards): the driver either completes the migration or aborts it as below,
+and either way calls migrate_vma_pages() and migrate_vma_finalize().
+
+migrate_hmm_range_setup() must be called even when hmm_range_fault() fails,
+since it may have collected part of the range before failing. On any error,
+including ``-EBUSY``, the driver then aborts the partial migration: it skips
+step 3, so ``migrate->dst[]`` stays zeroed, and calls migrate_vma_pages() and
+migrate_vma_finalize(), which restore the original PTEs and release the
+collected folios. A migrating call does not resume a previous attempt, so
+the previous one, completed or aborted, must be finished before calling
+hmm_range_fault() again.
+
 Exclusive access memory
 =======================
 
-- 
2.55.0


