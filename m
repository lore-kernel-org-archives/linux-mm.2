Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2B32606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 09:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xhXNqveU
Received: by kanga.kvack.org (Postfix)
	id C32536B00EF; Sat,  5 Dec 2026 04:25:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE3666B05B3; Sat,  5 Dec 2026 04:25:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF8D76B05B4; Sat,  5 Dec 2026 04:25:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D7086B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:25:05 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 29D9614031A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:25:05 +0000 (UTC)
X-FDA: 85509395370.27.16181A8
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	by imf01.hostedemail.com (Postfix) with ESMTP id DACE240004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:25:01 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=xhXNqveU;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf01.hostedemail.com: domain of 847807867@qq.com designates 203.205.221.245 as permitted sender) smtp.mailfrom=847807867@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796462703;
	b=tlfSO7SPgc/W84DEL+6hWe2T4NwS6fp8d2DV9eel6rNhGwgtcviOM5mtqp87FakuC3tfaK
	eh4v/S304GOalZSAivhPxRqwFw3FBwWQpofCNvnfPwgRYCbxQyld2RTrYKmukcVs3Va0BH
	GcSjfjkHPXAFjaotl0ZPrjW8rEfwckA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796462703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=JTmNGVFiRV2UzHkwJX6fZWHUhHozr+pg4A9xQ1Mbxig=;
	b=DKV+SiF7XhVvKa10fAI8M6KZl5pGqzEivvsM/TWQDpHu4Z20qDjs36QYzNJbSTPYHejE/Q
	mg4Ez/qK5OCMXwnLez5fRk8lK7Siduk0JfLReaXONhmjUO+/6aFv4NzH60yRxcpHpPeHa7
	ecCnJD4ik/GuXs85wuouNbsZgszXGzE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=xhXNqveU;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf01.hostedemail.com: domain of 847807867@qq.com designates 203.205.221.245 as permitted sender) smtp.mailfrom=847807867@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796462696; bh=JTmNGVFiRV2UzHkwJX6fZWHUhHozr+pg4A9xQ1Mbxig=;
	h=From:To:Cc:Subject:Date;
	b=xhXNqveUzqYgWNlXIxQpvHgup6x9SkIreOifX0dH8eBl0JgimcvGO241oFUyv3PhP
	 j64+e8fTkMnCB81DaYEQykqlVTldRdns6AKGRsVhfirHoVlXl0cM6ztkbI+lpToiGQ
	 vVOVDRLRLdWC6/vO0UpGVy7HNmYYDbI+fW2E5NCM=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 63622ADA; Sat, 05 Dec 2026 17:24:54 +0800
X-QQ-mid: xmsmtpt1796462694t222fnj72
Message-ID: <tencent_13BC58D584B17B82F43C8BBF7C61D3096E06@qq.com>
X-QQ-XMAILINFO: NT7uTz3cNku2GMTizeVAxdemSU9CvgyMXm5BS367/0HDFsZWnj+cTyZMWsMWA6
	 D1Wvf8sGJwTkMLFm182rNSaBjSVx6uJ/LuIcBqSdp1eEYRwm+RsGDCMBAokvGTnof3p+uXlLwuvm
	 2LofKK5Ue8hRAbXLFU20ZkTCZsRzJxpakacTgj6sX2SrOKZD+jraqzP7Kz6PgTckPFJOQ63pebWO
	 lXqJG8d7od9VWze2B1XerVt0wVB7kA3ixs/I4UtSC6pFuVYYw3dWanCLPYey3Q/fd4dXhkLFfRTp
	 6TchNdi/YqZZUMGvJW/z5LnYORqoXmp7N+vfxtAkBpY0q9icFO0Ir1okYZ/Pm5P+xPRrs+LDTXeA
	 xipCr+k1llc4K5l+xmKJd9vGXJO3lE42C//fLENQovgcmnWySquHUAyncXr/QEMJMeqP3tGQ/ZGJ
	 ZVWTjrqVKQKSItEFgSJ0K/xcuVuuJQh4cRxDWWeWXNXTk3aJz2AFT5X99d/RW5MCeLIXaeewP3Ez
	 mKgzo/Pd26E8jRxsn38i8dWSnijPRTAR5qJKZVH+pdClDaeHjkyzD9HGAghuqbHvz3fGcGT4Czni
	 pw5HLdoEpqtbnJzUys9vNZgpzptuk0XEij6uDgMGLqtck6rzE7QmaxRddirwg/6bViq+8t4jk4nL
	 cxFze1weWU5Zt3ZUwsUcEhuUq+HVn9TW0xX1EOMt0NvjwMbtLpv/mlKmrRfF5vanZVKNkMP6ukwT
	 0V/suIhiHO2YRDUJgjU6d9Hi9BjDE3FS4Y9/aM2SmVnR5PVxVjZo3Lc5kICua4dQDzb+G+ERccsr
	 7NRwWJeyqnkKlKRbimGW9KStlAvomZT/E4jsZVYhkj17C4pRiTT4cKPwHy9GZWTCCG2E2VITHG0C
	 eyCdu20jCkt8a+07CdE3CmLTgHv3kAiRfFSg1a2h3XGA1uOm87nYLBL9LQ0R7sUHslhwfwjqamHu
	 iXI1Wm1QZ5EF+PxEnleD2dYAKK+NN4gVncHvDKtUyMkGNqoVZbaMsEGCY+VSPCYqfuEg8NvgCmcx
	 ZMoWyoAY/TCxFB0D2bhhkiq4AU46h/tyxxApZU/pUY8UhdumDO+g5Idez2buNM/msTI1LBqqgOjg
	 WPNCCF
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com,
	kernel test robot <yi1.lai@intel.com>
Subject: [PATCH v2] xarray: add READ_ONCE() in xas_find_chunk()
Date: Sat,  5 Dec 2026 17:24:54 +0800
X-OQ-MSGID: <20261205092454.1444284-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: DACE240004
X-Stat-Signature: qffrot57nus5ganfp4ghxkjx5zs6awsh
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796462701-697759
X-HE-Meta: U2FsdGVkX1+Nx2Wq1eL2eLhhbmAo4UD5FF4XC8Op1OaSa/YPKwl5PdDkf5qncNCSy/b/Ttkj/zd+XHPCktXhC48BuGDCkbFc7zPP45/KnYU//u7ZGVNxinlqGpki6N9pSSjfPdVuZVqX3g5KRpNVbZEYVk/JhU6amWa4uPl1ts/DkeATNAufZHGxoUAo9z5iwAndI6Gz2ZhySfVwLRtzkmQ423a15XAUgTCFa8S6+ZdDBUGd3TuDZ7cFgCF2Lwn3j0xOO7eK0U0UQONn2jztU2lVMbw7dhoAVKoTlJR2I0h+tcjqjEif2+DbYLV3jjp4RwVVIqd7LsUOx7lMLiGSPNxCLb1N1QQQcCsKQZJAy8Hg6a9nvfT50n/YTQjGrl+sjaI2p9NOrd4c3Do0EVodxXrH6sN1Ab0Uzwn1cctN/1byPhl3AKBotFBBHjcL07s+6Ztrzmhn7pA0sSLKlVo6DYi+uXy6Io7Xov9Tyv37TfbhTB9NNT6dOjAFLkF7OF7KdEXXja2U/jp5QOzVUkbaqxClj3LQa62d8QVGE8G5MzwP5pVqifz52UUf+6oJbNIaChl3bim2aR25qoXXNpWWFL6+0lanC2onbUr+H3ixO4SflnVT3mrHMpvOKJ0muwkAM3y1EQxwpnr4wTyMFJrvxF/cY6sYP/d0OsmrQyUI0+PWxkP24yxEFp9tR3ZNMmo1A5jqxENQEoYJRJJqjW99JrnyTmEen6TlChw7kgqoJTmjW/asd/p06BH9vnX76v7qAVuUDl4R9kpd5yLWnwVKwrVnn6lMVDhxh1Fgqrez6/SUbcTqgZHeA5+xt5TPv3bhtR4rfErpweVgOZQNnTgzwwNaG+dIVwilkUZKlIEbgl3zt6z++MEhtNkrhwcSU+NywdUEWKVZ1iojRBXF1JTLoCQ0y17bbpQHTPq8xRAXSkLBFxl4V2O1z4Zdo8eRnCYAx15ZnML5chAknPgBtxi
 9r5mUFk0
 CnikyCcg00hHmR3Pks8Q+2eNY8VGexNyDTHpmI7IuOBpiO4WAN3W4irBXN7SF2qNuwUUMMq12DkUmmp3G29Eb0p87BqVo0F8eHEb0IUQI5oZJnN8V+NIP7786csKgvPZxaOO3d+aKVTrfT8jQ1Qbot3soXH+Z59iwBlyfNdUMt7/CDVt9KMFqx0ynTwqimflap1Kge7mBR4dWlMWDsOr7Mp5+bDcSUjyf0dxzkbT2jBxkQfzZCVLYjlnHCJMg6qmSP6sdWQwA3RDv4yqQ1DjKCAXm4/8EhKVAk7jxv1V0tccxy4f9/f75VWLOdt5v97KCmvpSOG1VN75qxfZTsK3WP+w6C9ZzDSWpWvvh2FDn3me5OfrWwN4OXY5TbYkeTWPv7wprGY/zrusa7/1w1oa+Y6q/yZS5lgzBuSdkCbipmXYRnKGGSffhG8usoK6T+GolN30cZiv2VPp4N5kiypKQ1URExQ03r6W08/bpMUHN7S0DDTOT7FQQ6RimH8NlvO8wbjc9aedF4XVq3Ym9WvZvdIC7PUxc7GOhtNEdS/H4eWtIzmjktprEdWfUeWFAvVOdBEfQBFpdwnoEtd5j+AallbFVfzt1o9Xn7saB6Xlo/wGkTuMUZyq9jHYNH1Er1E4jnrgShb+X0OpHOROh5qKFpCIprE3lInoBfPc2X5wtwq/GMrktiiTEgF3BsSx174UuMH8i3nLqoLyvntT232LiIaX+RDM5oY5Zfk0kGG+/IMxS7o+yWKKFdJbNrpb+SulwJh47
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xas_find_chunk() reads xa_node->marks with a plain dereference while
concurrent xa_set_mark()/xa_clear_mark() writers use non-atomic
__test_and_set_bit()/__test_and_clear_bit() under xa_lock. RCU readers
in xa_find() -> xas_find_marked() -> xas_find_chunk() call this without
xa_lock, so the plain read races with the locked non-atomic write.

KCSAN flags this as a data race, and Marco Elver notes the failure
scenario is worse than benign: the compiler can hoist *addr into a
register on the reader. When a concurrent writer later clears a mark
bit, the cached stale value causes xas_find_chunk() to keep returning
the cleared offset. xas_find_marked() then loops forever looking for
an entry at that offset under rcu_read_lock().

Snapshot each marks word with READ_ONCE() into a local variable, then
do all bit operations on that snapshot. This silences KCSAN, forces a
fresh load on each call, prevents the compiler from caching a stale
value across iterations, and covers all XA_MARK_LONGS words so the
32-bit path (XA_CHUNK_SIZE=64, BITS_PER_LONG=32) no longer reads past
a single word.

Fixes: b803b42823d0 ("xarray: Add XArray iterators")
Reported-by: syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cc64b6bdf649b54047e0
Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202612020910.b06ad2ef-lkp@intel.com
Signed-off-by: Shuai Liu <847807867@qq.com>
---


Changes in v2:
  - Snapshot all XA_MARK_LONGS words with READ_ONCE(); v1 only read the
    first word, which missed marks in slots 32..63 and read out of bounds
    past a single stack variable on 32-bit architectures (Sashiko,
    kernel test robot)
  - Add Fixes: tag (Sashiko)
  - Add Closes: links for the syzbot and kernel test robot reports
 include/linux/xarray.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802e..09e2ca9e35e1a 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -1743,20 +1743,24 @@ static inline unsigned int xas_find_chunk(struct xa_state *xas, bool advance,
 		xa_mark_t mark)
 {
 	unsigned long *addr = xas->xa_node->marks[(__force unsigned)mark];
+	unsigned long marks[XA_MARK_LONGS];
 	unsigned int offset = xas->xa_offset;
+	int i;
 
 	if (advance)
 		offset++;
+	for (i = 0; i < XA_MARK_LONGS; i++)
+		marks[i] = READ_ONCE(addr[i]);
 	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
 		if (offset < XA_CHUNK_SIZE) {
-			unsigned long data = *addr & (~0UL << offset);
+			unsigned long data = marks[0] & (~0UL << offset);
 			if (data)
 				return __ffs(data);
 		}
 		return XA_CHUNK_SIZE;
 	}
 
-	return find_next_bit(addr, XA_CHUNK_SIZE, offset);
+	return find_next_bit(marks, XA_CHUNK_SIZE, offset);
 }
 
 /**
-- 
2.43.0


