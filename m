Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05702606A69A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V21LobJE
Received: by kanga.kvack.org (Postfix)
	id 6ECBF6B05BD; Thu,  3 Dec 2026 12:15:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69DFD6B05C1; Thu,  3 Dec 2026 12:15:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58D456B05C2; Thu,  3 Dec 2026 12:15:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3205D6B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:15:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A439C120711
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:32 +0000 (UTC)
X-FDA: 85503323304.20.2D24093
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 04FC940005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:30 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V21LobJE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318131;
	b=fKcJEdSaL6lAa1F5gnTdd3/MX26GuZCKL5ilB1F7/080pjEnRJeHnoEmKEmvZF/WWJ0LqD
	cQbQAKHD2ZPOBhVaKx8O0kbdWMV3GtXSIV2676Ojk0WjfEuJPK5QnTMaYp2whSh8e3PZYe
	oCCiC4W9ws8dHWVfsYM1HNwhUj/xSxw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M92Dcq3rQIhCrRQbkiPTNprexy2yL4GhqPxg6eYxiM4=;
	b=rDl7HJ4Tb1pgAfEITnEfeUhYLQdpiNzTXD/ghyv6tdP0KlDu36F21e1KIwx3BECN0vgs1k
	lypKkLosUeRO8rtodFXdAyJi09Pt08Y/T5GITJeju4AG03tlqmvTayNpHcA+mZmJtY3NxM
	E0xCkcq/5+dwVgm/w5o6wUc1GkwVWKI=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V21LobJE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4EF7360ED9;
	Thu,  3 Dec 2026 17:15:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953891F00919;
	Thu,  3 Dec 2026 17:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318129;
	bh=M92Dcq3rQIhCrRQbkiPTNprexy2yL4GhqPxg6eYxiM4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V21LobJEeRJ3Dy5FO5+zQz8ezEh5VGOqyBfyX7OZiaOTAZv80WSZWu3vvfgje54w8
	 r552bg5KuWozJvTpDR8q8i1BL6jAICoKhzCRmJ190QXAVoM5kjgikErv6D5QUIoR2L
	 FrEmBipgD6iVpdEaUWZ43hLpaF1jDXvBgSIXa7ywleIO3bg/gbKzOSqU/vHD8n9IKF
	 MfRZJhX9vjv0jA0rCN65XKvxUD5JFaElurIjT9oB6JtESbykDcxe3XraV3vSRvOhwA
	 532altlSdiDwTXoDo2SRNnQfkLJ93M6iU8o47GWq6dFx4PJRJURGOd1/WPRWPZhmMA
	 teZ0B2I+pD7AA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 03 Dec 2026 19:15:21 +0200
Subject: [PATCH v2 1/4] userfaultfd: write-lock the VMA before clearing its
 uffd state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: xggiqujmmw3g7w1b4fxe4nym597w49w9
X-Rspam-User:
X-Rspamd-Queue-Id: 04FC940005
X-HE-Tag: 1796318130-625947
X-HE-Meta: U2FsdGVkX19zzNMN+Fc/yL6mvxc4RwCMlQJ+W8KPg9hcXqXnfOqdZ7fJByTdFh5GUJz5oIzHGIWuA/RrRfQwhlL0bmmF51QwhoYKjE8kswzSGzIdnKl2U1juSSdNS/i+z3KpPdR4tQllONoSiXI+l5XXyXMV5P2YugxYT7h5FYTOH6/BkD6rS3hrqvz+mJ+AuVOXV+/PAWJl5AScy4sj4tkjN+NHhFNi8Y4/Lqi/2R8Q0R1SalIw9K3wSOzguSjahtXxxYPQsfb86DB+xQ9Df80I60LsDaBFw2QOI/l8EI408+V1L/b2CN/NgIsMG5TaeaLNFZjuTB0QbgCjvOeUf9Q5GxS71zrgkDUHKCzY+aG8pQrCB1LzqNQcVtHLcNYwPWiG9EnlP745I8nsHFRXHpPnATWRpuUY+C5FFmls+rym29p5U8lDFDsFvGz9FBzm++ESPCHWiPNTltSZZMiZ2QbgOFkGgt2f3ut7Hzrbbyq+HZpVQijkt89SbbSq2YEoYb2KYFLDXg3ybNHe25uZQqpFgDsW8WI7eRLEtE+0E97qsAtTeFUDSXN8FQIiKfhCzGjRDdLl62jiM2EyP3j2jSlEhkw07Dq+T8hW8BSr+TfXAsu0f1557iMOZ2tXyTkLANgV6geV6zs/J6FBaIPfWSrRWLh8HilYAJ5ZD2UHIlGtiRjfCIS15bx9Tr+95p0is8IWS2WqyRB4DkmfyMJV9ErqIh2LoTothfnOYa0HrJaUHiWg5TXoYlm08LXbFReevLI047dZWKzUVzdP+IVeTsDorUJ9Nb0Gelq4Izv1pGJdtg5UTAPRn03vrcQ/VhFpnC5VVNCTq5H5tFFfMCDVaoyX6tMo1l2mrrIeh91CpwHdmETo2ohlu/gya2I0U87DdlyIRoS03m5fndewkDYT0qCmvCorScdD534zBnL4m3rnxiTim+0PE9sRO1x3UrdKBSA0H2fUFuXNZDMakAT
 zSQWgTw+
 JrXuH4OIYj+EcUjOUwZ+1ZokgkcltaW7nZANdliKnIzWCTGRMrRWAP3f1jbOv3Hcizdf5TY7lqDVbwefIr5MhD7nYJCg1uwRzoy5QVF7Da9b6VjQ7HmnROeqhKcuHKyi/bR6o/DPkJTMr2jxH2OwlbFgsqUiyLcOdpLOiNZAsig29bf09eUogpNM2d8+EJ1CDga/pNAz8SyuEqhvalctj/COkunKcLwtzu932VzMOcOJRrMob5pY6d059m7mkvOmBlGGZ+5RapWnW0Ii2sJJ7jgLsfn2UqnnksnTZwnPGMFJzhjBE2ahrYh3Idd0HZwOKXnORaDYe1dHg6SFF4y2COYhAgtuab14SFUgwe2ZkU/cU+zTQ0Dn2dzM0gLVmoOpg9xHWnfEXFOsWkJFeYZfSJ4b71KurNMNxa9mAIrZS1IC+YAbUghF8MgSuRKFviIA6um8pums6N6fGsJ+6KPBItkI0mB+KPcn7jvrchYj7AL7MXO6U6VKRkXbiQNKPuWDyK8Djk0BecfOp8VEvKgiKHwjiQ/qsX7llpsdPic8ZuZGpuBk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
check that the VMA is registered with a userfaultfd, but not that it is
registered with the userfaultfd that issued the operation.

When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
state of its VMAs without write-locking them. Another userfaultfd of the
same mm can then install a write-protected PTE in a part of the VMA that
userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
after the VMA is unregistered, and a later write fault makes it writable
with the uffd bit still set.

  close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)

  userfaultfd_release_all()
    mmap_write_lock()
    userfaultfd_clear_vma()
      userfaultfd_clear_ptes()
        change_protection()
          // walks past addr
                                      lock_vma_under_rcu()
                                      validate_dst_vma()
                                      // installs PTE with the uffd bit
                                      // at addr
                                      vma_end_read()
      userfaultfd_reset_ctx()
        vma_start_write()
    mmap_write_unlock()

  write fault at addr
    do_wp_page()
      // the PTE becomes writable with the uffd bit set

UFFDIO_UNREGISTER is not affected since
commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
waiters when unregistering").

Write-lock the VMA in userfaultfd_clear_ptes() before walking it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b4
Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-protected ones")
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b65..772adff8883d3 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2216,6 +2216,9 @@ static void userfaultfd_clear_ptes(struct vm_area_struct *vma,
 	if (!userfaultfd_protected(vma))
 		return;
 
+	/* keep uffd operations under the per-VMA lock away from the walk */
+	vma_start_write(vma);
+
 	if (userfaultfd_wp(vma))
 		mm_cp_flags |= MM_CP_UFFD_WP_RESOLVE;
 	if (userfaultfd_rwp(vma))

-- 
2.53.0


