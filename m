Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6570D606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVqko0Ye
Received: by kanga.kvack.org (Postfix)
	id 37E386B05B0; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 354D46B05B2; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F5CD6B05B3; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CDB5E6B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:29:45 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D5F58140CD2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
X-FDA: 85580319888.03.06D10AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 475374000F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CVqko0Ye;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798151383;
	b=CFbKH2I9Idd0mIoXUiuSvWlZrsK1HZbOXx860BBD8qso6EawGrlpi02cQ1u5jh9QhQS/Bm
	TegJ1Bjq4Bc7drjbsZUi4R8REvJqgfUy97UfvKyXmUABptbPYqf/elxu2Q6Y0i+tPunN8G
	1iUxuLStr/Vn7v4AThp1kfgixuEWFqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798151383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w/i/9A2irz54QTpH8zGLFSyYZ7qlUz4dvzCI/zMdDoI=;
	b=5RUGUbrgjLktLQIzZcxY5LOg5lZM7on4fiL2gCQWkDR8vhDsH9xwySQiwLlNg7ephIxgS4
	lQ+cumoW2a94opCbNElAzWEpKN+vlZpnM9s0UFAfEoBUsmhLag05l1hvWNLMKWiTwyTqMo
	GoFWV3G6M56CZJUhQKuVyYk22ZFigNI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CVqko0Ye;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8233761164;
	Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B941F000D9;
	Thu, 24 Dec 2026 22:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151382;
	bh=w/i/9A2irz54QTpH8zGLFSyYZ7qlUz4dvzCI/zMdDoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CVqko0YeKUXBjykFQ1i25HgXXOPhR4793SrqH2wr/a7bY7bo09qvtTzq36kG1ro5f
	 fyAcZQPDxx+i4x1308a8tHMKY5BOhO9bRVEi3UA07haWC4ny5yR3oqTEvJtCQWSnPy
	 3n2O0cfE4YJo55sbfsRzc5WuzouWHilKPAFLj9XXG84UV/5uLkBGXcWQAN7DTetWeP
	 GXmxUJyJlShILjKsd1usTHGECV95PG8sh4VJqUrr55Ne8IukwT3yUCRHiqMxsI+GjL
	 fxgkZkl2+m0YbkVeag7Db3B4Q8NeRZKr3JgAQxWaR8tmnvbDjez72xACKcwhcgCXgz
	 iUmEZ1bMrg+6w==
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
Subject: [PATCH v1 1/3] kho: read 64-bit subtree properties with get_unaligned()
Date: Thu, 24 Dec 2026 17:29:36 -0500
Message-ID: <20261224222938.811248-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rf5ittumay5n3jakpficdjfngk97exjo
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 475374000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798151383-605810
X-HE-Meta: U2FsdGVkX19IWCgIRyR0KICcw9eM6u5i9e3+2VR+CbuM0L901zWC0XAR3gjTv1GAe6q14lR//xEeoR72FsQPLKcn/3ohb8WRVGWha0FXL5e2aRpflkg+z53pXOF5/DbOIPsLFSM9utV1QtzsPdOqthgZAYbeQg6aRDWbNLXnAciFR2jZ83s1qnAVNZdJ5AKbGBTKtpfPDHDYTDFlMu031ZmSHe1srnN/5HPk4yYxpZ7A9N9U3fjCst4zwXa4vb1LhBjfDI5Iqcy96GknL8agCqSzTnBqo8tGS5ULJ1sbwpOsh7jJMc2hzMvn+/v2eY1/LnvBUTozIZTu5n6H8GOwYEq1ugSigVJJKhMMV0+8FqDsdlzIqNFnc3UYW7QIfk6to+/PDU7VdI87MXmmzeOw4OTbjFWEQURky+Uc60xV5fS2BbcKFygRiAFjXoNgUDMLeaq/Zw8+oL0FxPhqETlEG/jRP+dZL3QZ/3JGBFTgpepQrKcXO10wxMqO57ybJzBdiLn1dG046VsyPWNM4FAv+vRbID4PsdADYVEFKj2tqHrIollcqESSz/9hVWp+0EroDvvVgrZPRxqgL+w6O6HqAPZ8FwQ++dmC1N6b0a7kvbEj7OOBDyCsFFesgLbgwlJME09spC6lgdps3C2ypDd8mq88eWIQh4T+wRnbbRTjxUU51HzUqhTVisHMSsNW4Z2f3pnSuSk4iBrskpEHm/mBHK+33QXUaXpb8pgBhkrySTudvc8quCJ6fq/sy6lAGeqf0E5wTa1YmwIi2gPYgMuILtr5QMt/WjqVtMYzeCErk82+LeCJLcTLzhHskQDcs/EqqW0QRpgDUFBG7yTqIkB9KDGkbqV8syWVx4/fihQGmpWucxwzNloMHMiPZqL82ujFgOABTWzrrt0TCcggX0vom0QJgFZvXA9L5Yiwf32j3nNBi1QbZViG+jqwj2Sw61Bka0Gq2Ptn/msCpe8GFdD
 +yd6L1tw
 crSmDb43Wmjd0C7tSXdNPIVw2OH1idUmYVS2Aobcon+RpkUcp7CssGdemuwkQ7VSWIj8OdSLrgF8Bt9wpEpZ0eZD1aIxRXj3gIF5/txSgxh0KPu1rFl1KSSgmqadDwvHNRCqQxoDI/7CiV+PY41xojlIP2SUixdEOd5TaNldoBcfFglSe4winedkjd2pDhvH8OVzm5AVeYcKgaLbfcTdEVHD/lHd7lRvOeSRsZriZ3giSjY3+zH+iDbXgY88OpdAJ8uaasOulI+c7R+ve+LlNMq5D77ZXglvmnbnQRGKU+romcq7NDYSIX/n9VZ/PxqYdc/IcrmwtED8Lx0IGBj8PDqeFcAl3ae1JaisRzNcdjkp+lTjW9yDvfuOW5l38YqFO7rydDg0ITYBxHBaEd8sKxbP3VPATuZiHKukOGwUR4xPLmcvg5Zc2XGb06iHqST3osHdibOMwOoRiOxnnA9RrxSKTh7Nkej53sTs/li8v5ROvnHVkdifUvW8wwLNGS9q2+c2B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FDT guarantees only four-byte alignment for property values. The
preserved-data and blob-size properties each have a 12-byte header
and an eight-byte value. Their values are 20 bytes apart, so one is
always misaligned for a u64 load.

A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
load in kho_retrieve_subtree(). The same access can fault on machines
that require naturally aligned loads.

Use get_unaligned() to read both properties and to compare the saved
address in kho_remove_subtree().

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..0c7dd2e9dbb9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
 		if (!val || len != sizeof(phys_addr_t))
 			continue;
 
-		if ((phys_addr_t)*val == target_phys) {
+		if ((phys_addr_t)get_unaligned(val) == target_phys) {
 			fdt_del_node(root_fdt, off);
 			kho_debugfs_blob_remove(&kho_out.dbg, blob);
 			break;
@@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	if (!val || len != sizeof(*val))
 		return -EINVAL;
 
-	*phys = (phys_addr_t)*val;
+	*phys = (phys_addr_t)get_unaligned(val);
 
 	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
 	if (!val || len != sizeof(*val)) {
@@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	}
 
 	if (size)
-		*size = (size_t)*val;
+		*size = (size_t)get_unaligned(val);
 
 	return 0;
 }

