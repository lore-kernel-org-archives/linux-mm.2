Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8531606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WunApkqz
Received: by kanga.kvack.org (Postfix)
	id 147B26B05C2; Tue, 15 Dec 2026 16:54:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F9DE6B05C3; Tue, 15 Dec 2026 16:54:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F023B6B05C4; Tue, 15 Dec 2026 16:54:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B64C86B05C3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 00BB14082D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:29 +0000 (UTC)
X-FDA: 85547571900.01.B76CCB1
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4DD9416000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:28 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WunApkqz;
	spf=pass (imf08.hostedemail.com: domain of 3E7chawgKCGgJSGZRGIQMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3E7chawgKCGgJSGZRGIQMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371668;
	b=JGO9v1wN0QZvGWi/pRdXQquphPjnWyI1qpjj3RHG31jbUqfB8fsd2l4spW3djppTL6Y1U3
	nJqv0WMXe+dAesGNh5jOOeCwJ8RliZ/GNa5Vvgxfg2POFqASBg3R2zQxbsqdjHWDSsUmtC
	/OvGG6vPCwxwHDg1REB6y8Usl6OEe1c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
	b=EFo9ZYtftAg48L8zIIXXgjtkbTw5qFPmO1IgQy1PpXiwKmJNFF9ffWQ39fCu4Jzf1FsfeF
	EZowKgXlRCKHnLb8cK1YqVMUCq+ZuI/AlFAXz84YGoGOHhqx00hULtPh/CAGioyPK7qOdH
	giQwvj2/LST6F39KCT+IIEy7uIIIh5I=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WunApkqz;
	spf=pass (imf08.hostedemail.com: domain of 3E7chawgKCGgJSGZRGIQMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3E7chawgKCGgJSGZRGIQMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-866122ebdacso1016342a34.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371667; x=1797976467; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=WunApkqzTen+ois3BJlnofnLHLOtuvKQVzktJ5RuXEGihsP0h3spopHuLgcdmU08l4
         zDdf1UnTc91j0JNSyD1ja3XwWCmtGAlRjVDNun5+D+fuoWLdVu55X5O+B76NcXDMnRVG
         L/aoUoi/iW1S7dn6arYCySEjVp9CusOmQSnobtSVyKtCjueW8oTSvWYATipDQCPTdeXJ
         Pby5l/zZx9Z6WoshyhvWX45N6ZiUQAqcHkYvuyQw85IZSEknUHF3ESWnVk22CpFJ0zaG
         hiX2dHJL4d1yPg2oWuwtONqJpA4TuM9IvCNr1EzidqjbqBlwZxBoLBFSbcz8hkVmDBd/
         OgaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371667; x=1797976467;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=0tuLgMXUe0M+0LoEDPGi0cs9tqhO6TbuHccddtQf9/KxXeBovzyswdBG3qH/yT8JY6
         SL1tIktFAXFbeT7RohelnciTLqLynLiiiIvZW+lfYKAxB/8Ds+Elf9AfqVU8ek2/zxSW
         tDSj53GDFlv1RMTd/tdIm/wccncLohnZ4NZ8A/VUyr14Ue/Rs3uH5sxvzhSd8MMh76ry
         NGdlwhuuAgZ+dczyHS0WgMG5ip74xVl4ov5aKu2ry4lnjsEB3g4UI7NdDZk6YWbeJH36
         UcESruEq31AKoupZ/rbjU+RusWXqO5LcyNS+IH0Ke0XpSsqVvHcasPAFauKb+fVcQ6m9
         TuDg==
X-Forwarded-Encrypted: i=1; AL+hErFRceGR614qou9GMHKx14klRP3radFYvgRneBAxecpnjqKDMg6TNArIgR0U5YXhmlVSj9BLL8M8ag==@kvack.org
X-Gm-Message-State: AB4q+uFDji33Ho3WbecR+mG6FZL5/IzpaYffsi/WUvS0PCQ+AzELyJay
	KSnWVVlKgla3Ht/xiV52J2epWbMxoMKNjuC0Rh05KfKZ8bEgde+f+5uyB70Nw4OvVevm91Cr21i
	Sl3gGxZGyfzbKbg==
X-Received: from iobgr5.prod.google.com ([2002:a05:6602:4f85:b0:9c7:85f4:7637])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d4:20b0:71a:e0e8:bbeb with SMTP id 006d021491bc7-71ff7ec53d8mr47730eaf.88.1797371667171;
 Tue, 15 Dec 2026 13:54:27 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:02 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-17-dmatlack@google.com>
Subject: [PATCH v3 16/20] PCI/VC: Split the VC Resource Control restore into a helper
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4DD9416000F
X-Stat-Signature: dfigs4b6wgkjwyyephs8c34hdtyxm4xc
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797371668-274006
X-HE-Meta: U2FsdGVkX19gzVdn67Xpck6x9FLfbLU22g9UmPBuugNMKB+6jRDdS5qa7Zl7aR8gbb4c8Yfmv36NMUA3DXa+ANEy6twxfo4h2puZi1yNhLY02AyUAHY08jBnjoV06d32Ck63xuQYQqaxwAyeUrNlmWJvdVYVfv6o/D+7nFoWK04gZLSgUbn9ZnU9wJJ81YHV5VX1EJxlbmaaqdwoj9MCuRDGrNqbT7iILMKfxNnvpWf00lRFjw/GXqOOqxCF2/DpzvCSJ/N5Hc2OCZsnujgWj3uqpEsQ1vBHvUl/aBHbXBLP6xBWp7o9X7tc6pWq+6uoPOs8HiXX+VixxmjgCBLIEZ6Xt8ogqHgGtwloWrLQP4Q2rAPHwypZrnJB1IOWbhCLBMDssq088Q4c2H0rRR3gNPyp886NF01DhkrkceY4XkKy94hZs6nNCXVOd8GiCZMX54IBUUJIJoPlBvRqCeP5WKtJRyGcLJdgb/fTe442w7dFK25u+Cf2CLoau6VKFk4lUfK1uUz/Ak7Vbhn0WaCy30YPatoET8C0m1HRfQXxVpXr5Tpx8notfxagBQFgPyQWZGAs/7etuI+4iJQeG2Y+qBGQyWko2VcazoXGJdK5zZli+HJYHGcqcAB14ZHsrd+SoS33vkoKyCJQB0PqtAcgUcSoPi6uFwWicTJOcpzIsw+6LP6PRORtPrc2xTvxCUmBoqDgthbHPEIBjF1UCEqkOmxHyRx7pGMhnFR+OC++o6xFL0DvQDq8g1mJx+yCA8wa/I7hE4Ue1pgWD1QwgJPBquAOY4aKw5FguOclMbYNmzE5hP9Qd1Y+I7bzAiUtDYxn1FiVUAAZUo5MyyOKsO13WEUR6IhrRUfuHzFCDgmY3EetM8ZTSQYsAZ0aHrTW+zzGhl7/JHQwYDZs31FcNlC0kpPIHUIZnsH8ZzY5Ta2u+lOU9KayiP0dExwn6O+7slYipfL5Elw/hxTz+6IRPzE
 +jMgG1Ge
 eBgJbR9U581mBYjZD24KAcgKQcF7ObtVVH8qwLItDuFppx/G6g4BmuH9o2hJ128Xxo9vvbazPwLVFCVnifS9mHm3mFvx/zSPOlIeuanNfvFiSXMR/y55acA7I30hgzce11dPtuC2jADt1BUPHIjDSA84L06zBvcvn3JZ+wBBSqBfkh8gUZBqXoUEYtfEmt6y6n29wEjaPBQdqcijM164J5Y56AFwFCzzdY0wxdyk97x3jRgNCUenZIb8XQA65wLGV2J9Iixtc2lIXrs42hGHrPNpKjBjbxiZeb6WndbO3k7Gz+/8UT4Rhj688eRH7nslY1cTcxYDPZdJM8WnGN5WyxdO7k4QLHfbn5BrV+QUZT1x8H4X3baflMBWz7JT6RduacsNeJYn+u1ZEulTmHfLpNnHjiO4dwtbeujCVqiizo5owWNTAHy4EAlhAWmjgrJj+N0q0xibIgiCfbltfvYySAaeA+KrdlWtq9NJQHgEPZKNSibBCRk4TDjmGqRcZyDtnhrkCV9XRWZRurslOR3tTPSjLpvhHkiFQ+EjxGlOLOwJzc1hYx1WSlfdBsMXB/qPlz4vt6GzBJS0KC/faj6G3ISjJ4vYLdGnSNgweg81I5+wHzp+Aq2ztPrr+zhvh/la5vb/YCiv0Mc558AIiHMm1TpJIXmXVVVUzqAr7l526odpUC6eGcYjwePp3cd4RBHG6uxleS76AIffEeOGCu2PYGWHGnmOdaRDYI2FweKB7IUq4CbDkfBycNztzYayVRN/RaYJlBL3oqW5FBnW2wuNIhOkKCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the restore of the VC Resource Control register out of
pci_vc_do_save_buffer() and into pci_vc_restore_res_ctrl().

Restoring this register is more involved than the rest of the walk: the
enable bit has to be preserved across the write, the port arbitration
table may have to be reloaded, and the VC may have to be re-enabled
afterwards. Inlined in the middle of a loop that is already sizing,
saving and restoring three kinds of register, it is hard to see where
that sequence begins and ends.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/vc.c | 51 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..5b507207d56d 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -168,6 +168,37 @@ static void pci_vc_enable(struct pci_dev *dev, int pos, int res)
 		pci_err(link, "VC%d negotiation stuck pending\n", id);
 }
 
+/**
+ * pci_vc_restore_res_ctrl - Restore a VC Resource Control Register
+ * @dev: device
+ * @pos: starting position of VC capability (VC/VC9/MFVC)
+ * @res: VC resource number, ie. VCn (0-7)
+ * @ctrl: saved VC Resource Control Register
+ */
+static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
+				    u32 ctrl)
+{
+	int ctrl_pos = pos + PCI_VC_RES_CTRL + (res * PCI_CAP_VC_PER_VC_SIZEOF);
+	u32 tmp;
+
+	/*
+	 * For an FLR case, the VC config may remain.  Preserve enable bit,
+	 * restore the rest.
+	 */
+	pci_read_config_dword(dev, ctrl_pos, &tmp);
+	tmp &= PCI_VC_RES_CTRL_ENABLE;
+	tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
+	pci_write_config_dword(dev, ctrl_pos, tmp);
+
+	/* Load port arbitration table if used */
+	if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
+		pci_vc_load_port_arb_table(dev, pos, res);
+
+	/* Re-enable if needed */
+	if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
+		pci_vc_enable(dev, pos, res);
+}
+
 /**
  * pci_vc_do_save_buffer - Size, save, or restore VC state
  * @dev: device
@@ -311,23 +342,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 			if (save)
 				pci_read_config_dword(dev, ctrl_pos,
 						      (u32 *)buf);
-			else {
-				u32 tmp, ctrl = *(u32 *)buf;
-				/*
-				 * For an FLR case, the VC config may remain.
-				 * Preserve enable bit, restore the rest.
-				 */
-				pci_read_config_dword(dev, ctrl_pos, &tmp);
-				tmp &= PCI_VC_RES_CTRL_ENABLE;
-				tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
-				pci_write_config_dword(dev, ctrl_pos, tmp);
-				/* Load port arbitration table if used */
-				if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
-					pci_vc_load_port_arb_table(dev, pos, i);
-				/* Re-enable if needed */
-				if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
-					pci_vc_enable(dev, pos, i);
-			}
+			else
+				pci_vc_restore_res_ctrl(dev, pos, i,
+							*(u32 *)buf);
 			buf += 4;
 		}
 		len += 4;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


