Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C87A606A336
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kR84aI
Received: by kanga.kvack.org (Postfix)
	id 233A46B05C9; Mon, 21 Dec 2026 21:52:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 195DD6B05CA; Mon, 21 Dec 2026 21:52:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 084D86B05CB; Mon, 21 Dec 2026 21:52:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C91186B05C9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0A91C8175E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:16 +0000 (UTC)
X-FDA: 85570095072.18.36AB3FD
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2FB142000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t0kR84aI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907934;
	b=7b4G0ePnT0ntisp3yEPlPMXUQVESGZ4VSUBaS7nByhS9vzO0hzCYLqjB0KjK/u2YtNc4P7
	vO0+mTFBedo8yAkZ4aG2MR+Xp6gM1RFItRcK6jQWZa+P2uq+wSTFFeCUbcfQwttJ4WjyMq
	swWRG2SesMbNoHM7caQAwJfzUwl0Lzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FvyS1H5Xy7y73vd9jS1jkwutpZ58IdZHezO4mVQ0Two=;
	b=4A/5wyHU0uzZ63CuvbEeG3hKetkCEINl9EAKMGV/mywhYd2mspBvpR/x3a39jxfjmEg/Eg
	bD2lpA5LOesceDfP1em8GiVGqf7JnlvHnkAFd481Jr0bL9X3nKK3AVWHmy0ce7UWRr1Rh1
	zSsvsPiLsW/gx0/oGY4zqygLXOjPecU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t0kR84aI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so167435b3a.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907933; x=1798512733; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FvyS1H5Xy7y73vd9jS1jkwutpZ58IdZHezO4mVQ0Two=;
        b=t0kR84aIuLBF8RvKF0dQ0gb5xER01qdb1bswJ0pkhFV9347xlrKcKjusxxs9nLLHIh
         cC0yBbfTmW96lOD87hbHcHxxnrIgtIQlFEh1V6NFfRJklNIoO2XuRXTrrbZhFDAkAW7s
         +bVByt9IlnVyPuWaJAWexPy7I9VHHA0cd7SB70W7q7wMzO3B0jLTn5ldWda/j5IXJrA5
         +Dz5RyO3ryhNYyUsncTmIUHBjSN8C/9Lx6dKTEphCXbR2DfitbvPD1O4Skq8ZYl4Q0j/
         jgNUUUMHlLClsCM5BDlTXXutxTHx5Vt69rd3EVG2buPueCFyIzQuFc8xTBHESR3AJ0vI
         UdhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907933; x=1798512733;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvyS1H5Xy7y73vd9jS1jkwutpZ58IdZHezO4mVQ0Two=;
        b=MsDXeL23jdCuXoJWXtqlhpF6kQwB3cgzU1L+x80za0DUfjI9fUORczIBHgInO1dLhn
         Yw2lJuTxg4bWn51hHmqAyF3brMBnRu9IfdCWQH1gk2rsDCPC+BluiFCPdzVUiL1HMQIA
         yhdU1K4tTchEU2DqO+lLAIPrF9gy2mmKAD9nfAK1lwmkOJDpau8wuJsyYjtX33WHbpMs
         wADK/7MKFw6prTnWboAb6h5D3L+QChDllGoBUxQd0QEVRwKxvMybBoHHJ7If3O2HpN+r
         T+I8oPd7UdY3UV6BaqAsauAnRMrUbqQjIx+HNWI6ZIQz0Js54kH2Frn4MJ4YHpCBOcAY
         UsGg==
X-Gm-Message-State: AB4q+uFsPW8zee/YNNXCpS1GhYjQaMDAM+dV15kFTQ+2rnqxdEpJQlGN
	yY+Sfm2ePu2RGlwL92Yf7Q1T3AidamNh5VziitSF6Rvf3WZZRlLAVUnrPzt4vzBrZ+4=
X-Gm-Gg: AZFdTZdKzyjbe8eqor3suMWprW20DuyYey4p3S+/8rYPsxo5APsyNY966ZHuihiAdTj
	JUHG+bBUEwXaJZdKEFLE9AnUnN40u3r5yS7CXWSFEqrlU+CFfUBEK2X/UzfxxKU6/D1K454Y7ew
	hzo53NjeAlVT0j0ATF03HWpX+MLGT8llLEX1rRBOHDc3q6S9GihdIYrHVFcxmh2TZIQF1Fcn7uF
	X4yIOP8r/9Sa6amo8ayB0dDfrthl9i4Lq+uBJBDl0ujttSNvoZwJZ7u/YdPg4MDrWMAY1tOejqg
	hFZ9WGkU2W9EQ5F6kTOht4mlNQj2M2Z+dsn23ZLxeFBJZs5SnZT7QOs/zo5oqPr8y42tQGtr9B8
	Ipku2Cwsh5j6DYbgmoI+Ko0zW75EghfDnyGgN1OvjZPpMlp3WLUDY7+UfXWmy6ojYLJei42/xGN
	n6Tmm0wOukHBvx8dn6YstGQlxwNM6WBVOe1Dt84SSGXUGYmZzKBle0Ismy7BwydJmRCxAKDgt3e
	0sT5e9ZTu832bVhBhHaUF0OPg9GCSdx2ch+eBNIZE+1q5WBarciV/lTb9Gn7zRKl2WDcWrXjUs8
	tAy0J7FK4mddWCpbJfxBi3FRzlE+k9ooZ9bmJBzavsg1d/iO96+/oKrnTU4qv2dliKvd/W6XvTl
	UsWmU+Mk=
X-Received: by 2002:a05:6a00:2ea6:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8f274dfeb9fmr539419b3a.39.1797907933031;
        Mon, 21 Dec 2026 18:52:13 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:12 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 11/15] mm/swap: add flat priority-ordered swap device queue
Date: Tue, 22 Dec 2026 10:50:51 +0800
Message-ID: <20261222102026.16f384397572-12-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hgzgn4foe9gjb1w5tnq5ritiwd7mxy37
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2FB142000F
X-HE-Tag: 1797907934-843610
X-HE-Meta: U2FsdGVkX1+zhqnJv6VtbI6UYh9XlET/SshN+MAGlLMPBS8A6nU5GbYjfyKRS5vC1F328BCL92XwsENfktWBLNcJ7aVYlrkPtiwwMkewadS/DfHbzK8ipMRsg6kc0VcWUvwxlsK++hoIG+K0CS3beeIrnSFP6pExJQ9qW4lhlYvjes5Mno1K8goDkIPnAjuvWylZUaTUAb1q+VlyjVSPQKhx1qxjTWBR1z//JV6GEQB7Ob3KmP+vE107LnGNzC7W+318xK6Jyhand7aNluGOw5UhPw4ZybgMp2unAAfnvZTehUQFghzzTJQninUbKX2Ad0K/v225Aj044cFkAp8fHSrwtabPUhs8tYcVbL44ZIIS4tzDkXWzXWoNSUYyVcS7liixTnTspvjqkjONtRsCoChKwxHUIy6qxljKa/5ujK9s9WuIwMTov3T2XoBV1F7zPUkGAfK2E76grPMMhvnNT3gZg+plCXdDqjg97u8+imIB2ocvE65vXlLMRdKiqGldjpyDweJEMv8d//eUdL/mHG38UFuHD+xd+0GaCsC18CZ2HFJ8w5X294XvQLcRsfFRDVw8j4aG4742uWFXByMYxJUI4Pv1I1jWldKxYJcklogI+wb25OMdeGEQnO0BfuSUJ5GPdkq6TQDJDtabl6BMq2wP87BSnej6d7J/Tefv6RMo7gpUsW2zDHuOCc7P5V6M737vFj8PGA4Dnugvnu4FTyI9C11KXtRF1xbFmtmklNaz/4dQLh45BCrkTmQq6k7I8T1jWYcQeqDlun9aeR6ZbEzXX82byJrBDeN3oneJaCWMg3W4PGloQdF+p1oEb+MIzxX9nbdL9X93SY94Yg9mWVH2nU9euyqn4e4PmP5uZThZgmKd5cqyYmX6D4uZewy73IiANXwt/CcgOfgemgGnl3Va45n968bxBGFiXxLTgqo8OZcvFyB4fjBX/N2mJfZmuGtQjKDQBveV+QrHcSr
 nsGNGszc
 SP9Pw3ueAGtEXRbheo0C0Z8HxPua/HSoVcXm0aWYfWmN0+KF5yRQJ0JGGfC9XiDkd7k00OzYWkUCXHHOQUpx9fpbhUe1KquvBe1AItvoYZNvcNyqMHu4ePGyrB/O2urcGwqAAGb3siyd7XCONr+BEVoKUwfpG5NUpuBXbh6hwymkGaRcG5Rkobshs9Q4lelU3AVB/qepX9lCxnV1YjCDamaxbeWdpKItqmRrBNH2fzgE+SiD+kdRAYX8MWOryWneMgfHIcNSkJgnLOq6DuOOVE8NyJWV337mBTWdq2XLCsanL0+ppFAm3RK4GJzCeCYpMJs1xImFD11atqK/JyJ+h/9xEtXSB4uVNKwHSYMO/stJE5lugLmUsvcWXJj7wA3NL7sEPTujbBA5JgmvnKHbWKw0SC2loQ4m6zQZqKXe0Sad0ycRuN5Z56i4JxxTJdmYuwpO1MCqHqQdWDSS5FMgNZTU8jnTGzldY2wDHX8QNzZ5WoNuR0MJfv2HY8p6xZEL0SH9UjgJ6CT8S8GxQOhfykYZIBwjv1fIoqHrUcravdbcGqV75ZoEckRi4qmPH0Z1sMwRj/tyLcOUTNHJX8Uak6NYyi4xu7yoU/XdbvomyfPxGp5zcSj4SzeUeEsO+aao7S3dYYkbP95DkCZZyddoaeJBEs095CD6Mrd6onrV9tq03+eK/clySV+AwYMWPA6ffP/dhIpxGzvja9FUEKUMJ5Tf/C4moXn+lUKED1ok1Julou3W8xUZucxaDAvOASrSfpI9X
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace swap_avail_head traversal in swap_alloc_entry() with a static
array of swap devices sorted by descending priority. MAX_SWAPFILES is
smaller than BITS_PER_LONG, so a single word holds the availability
mask for all devices.

For a device at index i, dev_group[i] gives the priority group g.
Devices in that group occupy [group_start[g], group_start[g + 1]).
The final boundary is nr_devs. Store the reverse index in si->queue_idx
so a full or newly available device can update its bit directly.

Rebuild these mappings from swap_active_head on swapon and swapoff
under the swapon_rwsem writer and swap_avail_lock. Reconstruct the
mask from SWAP_USAGE_OFFLIST_BIT. Rebuild before setting SWP_WRITEOK
so a concurrent slot free during a failed swapoff can only restore
availability using the new index.

Keep swapon_rwsem held for reading across the allocation walk. Take a
snapshot of avail_mask and clear each attempted bit in that snapshot.
Use the first set bit to locate the highest eligible priority group.
Only consult the per-CPU rotation head when several peers remain.
Redistribute starting offsets and reset the page budget for each
shared group when membership changes.

After a large folio fails on one device, limit retries to peers of
the same priority so the caller can split the folio before falling
back to a lower priority.

Co-developed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h |   1 +
 mm/swapfile.c        | 211 +++++++++++++++++++++++++++++++++++++------
 2 files changed, 183 insertions(+), 29 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index d1dd28a84341..fdd53d35e59c 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -260,6 +260,7 @@ struct swap_info_struct {
 	signed short	prio;		/* swap priority of this type */
 	struct plist_node list;		/* entry in swap_active_head */
 	signed char	type;		/* strange name for an index */
+	u8		queue_idx;	/* index in swap_queue.devs[] */
 	unsigned int	max;		/* size of this swap device */
 	struct swap_cluster_info *cluster_info; /* array, one entry per cluster */
 	struct list_head free_clusters; /* free clusters list */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index ea378222cc11..36e1359b446c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -182,6 +182,158 @@ static long swap_usage_in_pages(struct swap_info_struct *si)
 	return atomic_long_read(&si->inuse_pages) & SWAP_USAGE_COUNTER_MASK;
 }
 
+/*
+ * Devices are sorted by descending priority. For a device at index i,
+ * g = dev_group[i] identifies its priority group. The group's devices
+ * occupy [group_start[g], group_start[g + 1]) in devs[]. The last
+ * boundary is nr_devs, including when the queue is empty.
+ *
+ * swapon_rwsem stabilizes this layout for readers. Rebuild it under
+ * the write lock and swap_avail_lock so each device's queue_idx stays
+ * in sync with its bit in avail_mask. Set bits identify candidates.
+ * Full devices keep their index. Their availability can change under
+ * swap_avail_lock while readers walk a snapshot of the mask.
+ */
+static_assert(MAX_SWAPFILES < BITS_PER_LONG);
+
+struct swap_queue {
+	unsigned long avail_mask;
+	unsigned int nr_devs;
+	u8 dev_group[MAX_SWAPFILES];
+	u8 group_start[MAX_SWAPFILES + 1];
+	struct swap_info_struct *devs[MAX_SWAPFILES];
+};
+
+static struct swap_queue swap_queue;
+
+/* Each CPU keeps a rotation head for each shared priority group. */
+#define SWAP_ROUND_ROBIN_QUOTA SWAPFILE_CLUSTER
+static_assert(SWAP_ROUND_ROBIN_QUOTA <= U16_MAX);
+
+struct swap_rr_head {
+	u8 offset;
+	u16 pages_left;
+};
+
+struct swap_pcp_rr {
+	local_lock_t lock;
+	struct swap_rr_head heads[MAX_SWAPFILES];
+};
+
+static DEFINE_PER_CPU(struct swap_pcp_rr, swap_pcp_rr) = {
+	.lock = INIT_LOCAL_LOCK(lock),
+};
+
+static void swap_queue_reset_rr_heads(unsigned int nr_groups)
+{
+	unsigned int group, cpu;
+
+	lockdep_assert_held_write(&swapon_rwsem);
+
+	for (group = 0; group < nr_groups; group++) {
+		unsigned int count = swap_queue.group_start[group + 1] -
+				     swap_queue.group_start[group];
+		unsigned int next = 0;
+
+		if (count <= 1)
+			continue;
+
+		for_each_possible_cpu(cpu) {
+			struct swap_rr_head *head =
+				per_cpu_ptr(&swap_pcp_rr.heads[group], cpu);
+
+			head->offset = next++ % count;
+			head->pages_left = SWAP_ROUND_ROBIN_QUOTA;
+		}
+	}
+}
+
+static void swap_queue_rebuild(void)
+{
+	struct swap_info_struct *si;
+	unsigned int nr_devs = 0, nr_groups = 0;
+	unsigned long avail_mask = 0;
+	int prev_prio = 0;
+
+	lockdep_assert_held_write(&swapon_rwsem);
+
+	spin_lock(&swap_avail_lock);
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if (!nr_devs || si->prio != prev_prio)
+			swap_queue.group_start[nr_groups++] = nr_devs;
+		prev_prio = si->prio;
+
+		swap_queue.devs[nr_devs] = si;
+		swap_queue.dev_group[nr_devs] = nr_groups - 1;
+		si->queue_idx = nr_devs;
+		if (!(atomic_long_read(&si->inuse_pages) &
+		      SWAP_USAGE_OFFLIST_BIT))
+			avail_mask |= BIT(nr_devs);
+		nr_devs++;
+	}
+	swap_queue.group_start[nr_groups] = nr_devs;
+	for (unsigned int i = nr_devs; i < swap_queue.nr_devs; i++)
+		swap_queue.devs[i] = NULL;
+	swap_queue.nr_devs = nr_devs;
+	WRITE_ONCE(swap_queue.avail_mask, avail_mask);
+	spin_unlock(&swap_avail_lock);
+
+	swap_queue_reset_rr_heads(nr_groups);
+}
+
+static inline void swap_queue_clear_avail(struct swap_info_struct *si)
+{
+	lockdep_assert_held(&swap_avail_lock);
+	clear_bit(si->queue_idx, &swap_queue.avail_mask);
+}
+
+static inline void swap_queue_set_avail(struct swap_info_struct *si)
+{
+	lockdep_assert_held(&swap_avail_lock);
+	set_bit(si->queue_idx, &swap_queue.avail_mask);
+}
+
+/* Pick an index in devs[] from the highest priority group in remaining. */
+static unsigned int swap_queue_pick_dev_idx(unsigned long remaining,
+					    unsigned int nr_pages)
+{
+	unsigned int idx = __ffs(remaining);
+	unsigned int group = swap_queue.dev_group[idx];
+	unsigned int start = swap_queue.group_start[group];
+	unsigned int end = swap_queue.group_start[group + 1];
+	unsigned int count = end - start;
+	unsigned long group_bits, high;
+	struct swap_rr_head *head;
+	unsigned int off, chosen;
+
+	/* A single candidate needs no rotation or quota update. */
+	if (count == 1)
+		return idx;
+
+	group_bits = (remaining & GENMASK(end - 1, start)) >> start;
+	if (is_power_of_2(group_bits))
+		return idx;
+
+	/* Start at this CPU's offset and wrap within the group. */
+	local_lock(&swap_pcp_rr.lock);
+	head = this_cpu_ptr(&swap_pcp_rr.heads[group]);
+	if (head->pages_left < nr_pages) {
+		head->offset = (head->offset + 1) % count;
+		head->pages_left = SWAP_ROUND_ROBIN_QUOTA;
+	}
+	off = head->offset;
+	high = group_bits >> off;
+	chosen = high ? off + __ffs(high) : __ffs(group_bits);
+	if (chosen != off) {
+		head->offset = chosen;
+		head->pages_left = SWAP_ROUND_ROBIN_QUOTA;
+	}
+	head->pages_left -= nr_pages;
+	local_unlock(&swap_pcp_rr.lock);
+
+	return start + chosen;
+}
+
 /* Reclaim the swap entry anyway if possible */
 #define TTRS_ANYWAY		0x1
 /*
@@ -1321,6 +1473,7 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 			goto skip;
 	}
 
+	swap_queue_clear_avail(si);
 	plist_del(&si->avail_list, &swap_avail_head);
 
 skip:
@@ -1362,6 +1515,7 @@ static void add_to_avail_list(struct swap_info_struct *si)
 			goto skip;
 	}
 
+	swap_queue_set_avail(si);
 	plist_add(&si->avail_list, &swap_avail_head);
 
 skip:
@@ -1437,41 +1591,37 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 	return true;
 }
 
-/* Rotate the device and switch to a new cluster */
 static void swap_alloc_entry(struct folio *folio)
 {
-	struct swap_info_struct *si, *next;
+	unsigned int nr_pages = folio_nr_pages(folio);
+	unsigned long remaining;
 
-	spin_lock(&swap_avail_lock);
-start_over:
-	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
-		/* Rotate the device and switch to a new cluster */
-		plist_requeue(&si->avail_list, &swap_avail_head);
-		spin_unlock(&swap_avail_lock);
-		if (get_swap_device_info(si)) {
-			cluster_alloc_swap_entry(si, folio);
-			put_swap_device(si);
-			if (folio_test_swapcache(folio))
-				return;
-			if (folio_test_large(folio))
-				return;
-		}
+	percpu_down_read(&swapon_rwsem);
+
+	/* Each bit in this snapshot gets at most one attempt. */
+	remaining = READ_ONCE(swap_queue.avail_mask);
+	while (remaining) {
+		unsigned int idx = swap_queue_pick_dev_idx(remaining, nr_pages);
+		struct swap_info_struct *si = swap_queue.devs[idx];
+
+		remaining &= ~BIT(idx);
+		cluster_alloc_swap_entry(si, folio);
+		if (folio_test_swapcache(folio))
+			break;
 
-		spin_lock(&swap_avail_lock);
 		/*
-		 * if we got here, it's likely that si was almost full before,
-		 * multiple callers probably all tried to get a page from the
-		 * same si and it filled up before we could get one; or, the si
-		 * filled up between us dropping swap_avail_lock.
-		 * Since we dropped the swap_avail_lock, the swap_avail_list
-		 * may have been modified; so if next is still in the
-		 * swap_avail_head list then try it, otherwise start over if we
-		 * have not gotten any slots.
+		 * For large folios, retry remaining available peers at the same
+		 * priority, but do not descend to lower priorities (split instead).
 		 */
-		if (plist_node_empty(&next->avail_list))
-			goto start_over;
+		if (folio_test_large(folio)) {
+			unsigned int group = swap_queue.dev_group[idx];
+
+			remaining &= GENMASK(swap_queue.group_start[group + 1] - 1,
+					     swap_queue.group_start[group]);
+		}
 	}
-	spin_unlock(&swap_avail_lock);
+
+	percpu_up_read(&swapon_rwsem);
 }
 
 /*
@@ -3096,6 +3246,9 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 static void __swap_device_enable_locked(struct swap_info_struct *si)
 {
 	lockdep_assert_held_write(&swapon_rwsem);
+	plist_add(&si->list, &swap_active_head);
+	swap_queue_rebuild();
+
 	spin_lock(&si->lock);
 	spin_lock(&swap_avail_lock);
 	si->flags |= SWP_WRITEOK;
@@ -3104,7 +3257,6 @@ static void __swap_device_enable_locked(struct swap_info_struct *si)
 
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-	plist_add(&si->list, &swap_active_head);
 	add_to_avail_list(si);
 }
 
@@ -3152,6 +3304,7 @@ static int swap_device_disable(struct address_space *mapping,
 	spin_unlock(&si->lock);
 
 	plist_del(&si->list, &swap_active_head);
+	swap_queue_rebuild();
 	total_swap_pages -= si->pages;
 	atomic_long_sub(si->pages, &nr_swap_pages);
 


