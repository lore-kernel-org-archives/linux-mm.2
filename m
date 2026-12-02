Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B966C606A684
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:01 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0E6586B0644; Wed,  2 Dec 2026 04:55:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 070B96B0651; Wed,  2 Dec 2026 04:55:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2B926B0652; Wed,  2 Dec 2026 04:54:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7CBEB6B0644
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:54:59 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 038ED1C2973
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:58 +0000 (UTC)
X-FDA: 85498584318.14.61D0763
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf14.hostedemail.com (Postfix) with ESMTP id 24F00100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:56 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205297;
	b=dNSrBe/n7Sgo6EgokV1f5u4c4PsE9bphp+Q6XAKoTddzTy7BLj/etpHDMxB4OMZ2p62r9h
	Obxg1z+5NVcKseP5/5z5v2gGDWXgBgm57Tf4wfpNbg5SR1kBrmMsLLTz0Jc8cH85iEpvNW
	bOFWyFHgvbzEtzTzONVVIr5ftFHJO0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F/rjYOwo2VZQ5My2yAAe9Tf2fyDNxCEZvb6B0ywXxHY=;
	b=UJyN4fuPBFHgVdJ+m/CLs/ZKMDxLXeLxr3R94bBF/SVvrmDNJhv4PkN8m9BrR0z7np2SYH
	vHPHATL4emEHK4qiHQIGfke2q9Y5oQgBwhFMHeBtqLkObYUrWTyns6LUoCbPqf7D9hfG9A
	t/Ndw1qFR6MPRx1tiSbsv3LpitN8oR0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so132492705e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:54:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205296; x=1796810096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/rjYOwo2VZQ5My2yAAe9Tf2fyDNxCEZvb6B0ywXxHY=;
        b=H808up/wFtDQICVvFJB/dOOsSiwJNyXrgOZqHKZOjR+rVlGloLCFA+OCXZMQGdl3Y4
         nTA3GG1agiiu5cn2JWCiHvYkG/MJrLL47AQFGePjBRMtvMFoO/EIZVKp7NbsM4F22gX9
         NXncS1YfbA6NRSWp64WoCBlcO+V9PAs6mFa9U2BXgh8/E+vE8XDuceVCZlTspfcR3RDt
         8qIHGAMYBnYkmUPWQ5RwOvpNFTpueADVM/hSqBAt7IKjbYuGotBpwZQ/ovsB9KAXwJns
         jh32uPlibAEdKPs+nR0lU5Fh/MSK9JJeqNdbPxTBlOY2v4NuWRbWGmm2eRzBpqGsnMvK
         id2A==
X-Forwarded-Encrypted: i=1; AL+hErGqeSgj1kBjMzphezyK/KM+bO4wOvt4xYC0fCMesB5kSdIULZrYNc2E5qfRC8ggsONbopXWBmwaQg==@kvack.org
X-Gm-Message-State: APuU4Z+xi3qYdy26d2aaR49wYVDxjx7p0zIl9eXtR0IGyKlP97pQevbN
	jY2pdoqJ6OZnEwsAS7OawAJ+nhTL/KPH8gh6JMBY2ATaRKWu489hrMST
X-Gm-Gg: AZFdTZc6S8e/z7NFqlva8OOkmaUPN4TMpuhPH8HW9NxkkLVmJsWBbvs2bBxcEWy7Grv
	ZF2VCyUENRU8509MR2b6KIeFeGzA+V6lTAHLonlf4b//ySwIgXxKX5Ydlp3z/xw4MssYD0hw8Su
	ntIQF4xNhpIzNniG7V8RZnO2Pqk4TkYXpfhyW9avAujeFg7bvVU6WnfdpeavV27aGdyCQZ2UtEc
	x5uDtBNbSz21q94+bgePirIzUke0Tb8ZwbcwDVIXzA61hd4JPnwpO7YvcqQOwETngi+AOJsZTKl
	E6wEGhl/KTqi0qet5BlPvlH8xovPrrAqbkw3gY0oSy3IlHROr0ACjC/aRVrulogAcOpoLDuUKrj
	V1Amjnj/RVXapytEqslZ1xu/S2VBKB3Frmhn+7HlVDz1qYiBe5byYKwwVUbTvEdE+SywUdmUJEO
	UZy65C6A2DhNc0gH6QyKntmqeLnNKv8YLNFtKicd6uH5oV9eZqhYStYBjSS6VY5i+Y50XeCcBDI
	g8OK4Dhm8EW0wQSkFn5xQzgUBU5ArMN+TqlLMhXQIhgvIjpij6KT6/E78NTwM3hrMV5qXmxx6wH
	1osuDT4OPO85+HKOOOWdfynkLAcUV8tNIwAaL/Q=
X-Received: by 2002:a05:600c:e558:10b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbc9f80cb1mr97341085e9.1.1796205295742;
        Wed, 02 Dec 2026 01:54:55 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:55 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 01/10] memcg-v1, oom: do not sleep in worker contexts
Date: Wed,  2 Dec 2026 10:53:54 +0100
Message-ID: <20261202095450.296675-2-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zsdw1f1o4xxu3qwj94bxck6wjbmwxr3t
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 24F00100010
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796205296-765656
X-HE-Meta: U2FsdGVkX19dpDWXY+PRRM/cndou8I+FVqwhKrWvQa9w4T1dizzo8rZybYjdWNNYYGMtiQtAW8+J0OYoQ6WlwUG9EAcM0P0k2QyQadZ9EzDD3zz1XWcWbxU4sveoyO7JIBCtC6tTTvEaQyP7QzlZiPVhBRFoqQggurEN6e7wX5tgW0Bfm8eUtSLUKFeY0jbCM6pXCcTNmoKa+wDzudAe32T7nUR3symCHum2Y10Alst5Zr8FFn1MtdjICR8p9RX+9vTTQioF7vwWXZPQpyraxMnpo7J2BLiguPEe2ICXeCzD3O/41YQuP81MthchU0+IZp2V7SkNPoc54oel5kvr0HRpSkTxLZXgJeoBEc3vnobYVHDK1xZWtWS6xJhyGJXkUHVOfPgWwvo5aAJ/EGeiKfVGT5O4vVWkk3Rl1QoMtoMpvXrV4YBDmaOqV/V123YAcu2KLN1pkcxbfJX5+R9bgGq2jG9Le6HGRfV4stsYuxraY6qvgO9BkJeKKXUDcObi91cPPHThBfIJ4UjvBmk0b991VpCaArWahxWYP5dBbocG5WWvpgmjiI0bcyBGZAfoE7oqT2erunCinpQC++ggq/gmhAsmYSNxHTmcap4lz2tK2aM85VD4MSoQ14EmKKMgCoPJCRQGo7RN5IVTm8yWwWFUODT//EHKzS+gtSOC5Q3Netz7fMMQNUz3m8fDA6HvrdayYoI8PFXErKYodN/idrlJFJwUMAWIXYdL35KuDnzpMr07xK4Tmkw0CyrBR0AjFjbz+n7xNVLvKDMgmYCCgTBYcmjrr1owlEnJjehReThN0wA/JT3JbZllN/TudE/J20G8WBCGpfAgI+HiseESjDpwRg0SRUxS+wuOVVgTfPM29ip0uGeyJNSxqyfOJp/NPkC6QRWGqDTSzMl40fw3Of+lMLxa3VwZbZoqKdFCFdaMNz7L+PbV/2NPHMT4EyWYeF2VhWkuSG9l+1y/G77
 mUehlHyh
 xVoPl8ntWC2hE5wB11ICFPPJ2RDatNKL6BJKiYURRn8ia8oG2kpu7D/OhWiiHTEwV2os+ECNkB00uWrq1zicRx8ZEfj1UG71j31TQx9v8EAngNzYODSQEUOOICVrVijP+bKwSokFS4mPxhOMJtBVNDmYNHDk7VPQFKdgw4DDMSWYlB8UMGqsUoD7dBqMjjFS8VWM02e94y089cJm02tvqyzc8eNbdEH6SZtLiXbcrFmraQHfSXmeU98OPnaXOH7IF9zcgQYI6mJJf7AJ2U9q3uN6WvhtOygN3+prIGIjYVUvoKDwHy0W9HFPGKvOhYiYsDnrJ1hmi/JPhscBnAw6/KQMeyHiR6Yh1NUX+sNT6rW4LjNc9fTAYsanY/JJAb4wpHN/BsZ56Drsm2YWmbyAyc0BJVIz/YW3b3C1jTM1jk9qUcjj6OCYAWDYEmVYQ5RujTiZQ34a/SQ6xoUBGpSpIdBQKxOwLLe863WjFiAm6Mulq0toU7gFnR4NrpOu+YvhSByCglP/9g4kYvZ8On5sWXVMUDaYS87a0iwjckSOmK7MVbWefgBvoXvCIAQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

SVA device faults at the limit of a v1 memcg with the OOM killer
disabled can leak a css reference, or cause a use-after-free of the
memcg.

handle_mm_fault() enables the memcg OOM handling for FAULT_FLAG_USER, so
a failed charge can leave a css reference in current->memcg_in_oom. On
VM_FAULT_OOM the caller has to drop it in pagefault_out_of_memory(). But
iommu_sva_handle_mm() sets the flag for faults that it handles in a
kworker, and never makes that call. The pointer stays on the kworker,
and fork copies it to usermode helpers without a reference:

    kworker                            usermode helper
    =======                            ===============
    iommu_sva_handle_mm()
      memcg1_oom_prepare()
        css_get()
        current->memcg_in_oom = memcg
    call_usermodehelper_exec_work()
      dup_task_struct()
                                       handle_mm_fault()
                                         css_put()
    iommu_sva_handle_mm()
      handle_mm_fault()
        css_put()

Fix this by explicitly avoid oom_disabled path for workers. This would
simply fail the charge and bail out without triggering the oom killer
same as if this happened outside of #PF handler.

Fixes: fc36479db74e ("iommu: Add a page fault handler")
Cc: stable
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol-v1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..f2391eea4e0d 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1100,7 +1100,8 @@ bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
 	 * victim and then we have to bail out from the charge path.
 	 */
 	if (READ_ONCE(memcg->oom_kill_disable)) {
-		if (current->in_user_fault) {
+		if (current->in_user_fault &&
+				!(current->flags & (PF_WQ_WORKER|PF_IO_WORKER))) {
 			css_get(&memcg->css);
 			current->memcg_in_oom = memcg;
 		}
-- 
2.56.1


