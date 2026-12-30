Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62675606A689
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZGhq+Ix
Received: by kanga.kvack.org (Postfix)
	id E6F696B05B4; Wed, 30 Dec 2026 13:53:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E400F6B05B5; Wed, 30 Dec 2026 13:53:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7CF66B05B6; Wed, 30 Dec 2026 13:53:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6596E6B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:53:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C3CCDA8B06
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:33 +0000 (UTC)
X-FDA: 85601547906.03.EE9FF03
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 3143216000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:32 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eZGhq+Ix;
	spf=pass (imf08.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798656812;
	b=zKgHLhSwH+GLTfXbEkcFLE5jtev8mVjd+RAgAo0mA0Afzm76OhCxEFteDUaRVELZA3TcQo
	YiCtBIrhJ0oze/zvPEy/koerZS0hm770R/3+3IfZrLQpP2hNkj0qk0BxuW/p+HcI19dDr1
	gIEmeiCAkeorsBmC1rIwrjDumuS62Uk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798656812;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+q+rwrvm7LsAmqSz7xez6DCrNtfSRpdRV2w8IWIwNRg=;
	b=W6OsUzDRf7RZDBvsJLEn9slaf0hvGZc7IYc39hvGdwuCD2m3fSrv8oE34jmMzAmpSM2PXA
	ImUK2t/3EN+Cyf4YoTkFJmY1ncut1yXyyyCu30CvCIlp1bXA1OrDT+0fnhgGvEl2lXKmhE
	o4U5gazNUsnZafxvgFAfAsz22xc1fTo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eZGhq+Ix;
	spf=pass (imf08.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C73E3619ED;
	Wed, 30 Dec 2026 18:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B390F1F000DA;
	Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656811;
	bh=+q+rwrvm7LsAmqSz7xez6DCrNtfSRpdRV2w8IWIwNRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eZGhq+IxAEG7RVg9VFz8Jtnv6Tk7K3yo1tu1/ZhrParT4tQPKLhGRK80gSuCHgTRp
	 B5exPB5T7kOFMO3oFxTkmP3lNIPWy1bf3KAKW7MBTs+D53QYJfhV9smYroi/oui2yA
	 tfmTUw/mbHU1/HFhjOIPRluKkt2eMzQeoKDJQo/iBZDj453kDRNfHziCHF0QauhvHk
	 /UfMiB206lw9XsHPCwO4Xx7LyxgHeaexGQPz9FUa1+HB4b1r+sDoticlJmd7jUyvet
	 mfWqM95HHIesbi4SbIYmwUEaE3/NB8xNF/TFC2c0mkmaXanKKuwjur/0dkrVbqnblz
	 gwPVAQoNcS3sg==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 3/3] of: kexec: remove stale kho properties even without kho support
Date: Wed, 30 Dec 2026 13:53:25 -0500
Message-ID: <20261230185325.3308678-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5kjiaiyi151wrq94mnk3fwombobu8zwy
X-Rspam-User:
X-Rspamd-Queue-Id: 3143216000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798656812-389123
X-HE-Meta: U2FsdGVkX18m3WSC/U1zs3m152KkxQUCzhf87HZxyTtaENj3EnVoVMvDtpMTr0VodeuCTA08nM/kTim2jJwmGFtDS+Fzy2Qy+QF5prFermgMz4KCgUl39MUoCFYjC0fko5lW9OR3QWkfYNUfGoJRvHNwHQb8CfuF0goDITSepVH/zbOcJAtIQM/HGCiX1cL6JuDf7rfFDJ9RhUwXBXjPtEKX/l1lNsp/qwi0OQv/mph7i4cfWUZxkgw0tWot6sb2Palg63RpZ+DTBkl1SuUD2GWfrSoonUFHzBbcBF9bhBOkgb78q6pGCjyBDVDI1juBt+9Y0+1hqjPvZ+xuJK3Lt7pk224vSmV6z6TGuRXrp5dPCvjNmGEp/ddPTHdrXdtVP7/eVQni0aWU4KmdmNqAtKXxrer9OAj3acIjldMIn7iNCN1QDR7RhLDrypMNsUXBoML32sHHeFE8+TwULVbnY8Taq3UBmE6n/e0TYlBXT6SmLY4UqP1ks+Wl+/WNLLwvE93PnISVHkavUWLVH8myWZ/IZ01oIHDgHZIo+ttxyZwC11nLE8NhGQYHPCAwjSuKHjLiH64DbhfB66pZuXhrfs4MyMCnW0jTJk9OZLj81LIwNlfICJOoQYDfFQuPrIGrW1UFB/uFzotsUvhkYRKujreVGDT/b0BB4wFqmA7M9kcDWnBRVwKTTkrddxmdZoFg1R+K2iVfnaZEX2QZZ/oVCwmpoM51Y6+ONYCve22Uknab0wr5GOh8+ijXyKgWAAZ7lHe4nwBOzztRYC+jJ2CXhgDBNIWqNvlDxKWLgoR4KXrEu/S0mnUEXzZxj/Y8D/4w/GoS5X8gkeNFH9K2IU36In2jQhnJJU01YRf+bdEBQ7nCzqXnsxvCVezAXV/aW+JwTmq5lZPNsh91XTo47w+wwZqBbY/eAr9vYh3cK2X7Gtcpm11R4nqUYM9pe7eb9r5X8od/hMovoac9by1XXxE
 EsrxFC8h
 dSRtpQJr+X4spcXnf2PUkbKSZqM6MOMRK6sO9VT3c5HT7UCwkKyF0SM7/BR6482mMCMjnMZcUs985Qujgnd+6UuEOp3i5Fjm/W81/1D+44L9jRSNeCQlHZQy/wYgDPbwfBgl8DT2+ffPdfgMQrhy3Z5MyTJ3xigwm+treQYohHgVwamfS2g36pEpCYyapVSJlhgWYYc9nCrcg1TC3Y0BCMdiZPIr9RrvMU+/pIGR+jj7vQh/xnJYPYRycjos3gonrkbNDmJ0IivkeH0ClMlYp3DuGFjxy52wPht6wqckRzBDr+cYDdUlpu+SXyViHpII9K6IQjp9n9cbNJaAJS5HOTiT5rKs2YMWCckj9YJ1oVP2uP8j8f6B3iIvofh1sl83OlR9WnZDyTFsE1nfBA1ZeVEckDwce+duxBPzYgnPW3IzwUEbeaZfQPqidM4kXXCAtHt0MKFpp3t7uWXk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
properties in /chosen and can reuse the memory they describe. On the
next kexec it copies its boot FDT, but the code that removes those
properties is compiled out. A third kernel with kho enabled can then
try to revive state at addresses that no longer belong to the handover.

Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
new properties only when the current kernel supplies a handover.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 drivers/of/kexec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bfd38..e6ccc66df002 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
 static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
 {
 	int ret = 0;
-#ifdef CONFIG_KEXEC_HANDOVER
 	phys_addr_t fdt_mem = 0;
 	phys_addr_t fdt_len = 0;
 	phys_addr_t bootmem_arr = 0;
@@ -271,6 +270,9 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
+	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER))
+		return 0;
+
 	if (!image->kho.fdt || !image->kho.bootmem)
 		return 0;
 
@@ -288,7 +290,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
 				       bootmem_arr, bootmem_len);
 
-#endif /* CONFIG_KEXEC_HANDOVER */
 	return ret;
 }
 

