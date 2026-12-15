Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53540606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TZAiPxLS
Received: by kanga.kvack.org (Postfix)
	id 629386B05BA; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6011B6B05BC; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A3846B05BE; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9338E6B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D416A160824
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:17 +0000 (UTC)
X-FDA: 85547571354.05.6455A0F
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf14.hostedemail.com (Postfix) with ESMTP id 13CF9100016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:15 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TZAiPxLS;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3BrchawgKCFs6F3ME35D9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3BrchawgKCFs6F3ME35D9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371656;
	b=u17mHj3GvhJUJwP7Ty5J4Lyza5Egw0HILRJPnf/jv3EF6zBI41+QMUOD5WuwKHqo+GL9wi
	jqD4F7qTOfVUPSDZjtlQGiTpxkuffYxdwk/92EZK4nHQILD7pv8XIroKk9rIEINzEqILdW
	gVOYMITk0jNPVKjUbpCIlOyPEFzCaXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lH7sBEhqukvQbkH3vyaRtfKbhAO/+/twS1jW69TTNyE=;
	b=15fBcB1/1OgiZxEKiXhEzESzRWIS7CPHZodKEHlQAxFtaE4d2VtpyxRQLKj2zyfENi9HmY
	A6VC3W1/dc+0tDr0LZ/AadkNU8LCIKpngZu371NPL8cBfMt0r4vyL2CYLUX84bm3NjuWYV
	16ik7DzgT/skFCePs9S/78vdbX8354w=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TZAiPxLS;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3BrchawgKCFs6F3ME35D9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3BrchawgKCFs6F3ME35D9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71e03f31ff9so579016eaf.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371655; x=1797976455; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lH7sBEhqukvQbkH3vyaRtfKbhAO/+/twS1jW69TTNyE=;
        b=TZAiPxLSGZ4ecT48pdqD+FVGju2tDL6WsvclOEbaAB2Wd2Vdxbu1tR5mS9+8nckZd3
         3TrZjXQCgOkoKTDzM51TcJr9qX5o2qlw60MRv7KBbSlgEufwJzE0X8N2t6++yl1PC7Vv
         MdY+GxDnAA4SeaW/IN56xHr+294br7Vz4WM93ckreUJ/T9sIV7mBlrRInRaYTROY4iYA
         +FeLlvmJoOlWj0DtJ6jJNnsrrw7go5MMY27hbNcWB83QYYpmcPCpcDr3WCRNDdfIsmxy
         hFkmh1psZdXKSciL0wnrlaA1iXoLKe7ayJurJeLidAdCK+F0VJ65SQY15ORoQ5QY+bvS
         ZsKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371655; x=1797976455;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lH7sBEhqukvQbkH3vyaRtfKbhAO/+/twS1jW69TTNyE=;
        b=yj3HNTj3s7Q1vNpw60EQGISrEvWOQVuTVk31s6nvc2Qcr2/SxhAiEfPVPG5rX4Cvmx
         6qyH2uTcjg28AJEOGqynKDRNTtgeDRrfBI1bPwSywgvAqSMepJ3OYFYMe34KikYLV9Vc
         btfgkbO2ZVWGa0inca3lpyzfhh/BdoSHMoVRdcckIBx8SbKxG7aRHYAmQ6Tf7+DcB1FD
         c5Ira9NWX/8KAnK+fVEUC9MMbBL+P0B+c66WSvqtv6nfpz9+8RvIcBnjieqvFyAFSjZZ
         uZ+jmIC9rr5kuJEGa8EU8GJvXKCz2nuCBACFRi2q96bOrxiF1UncEGquSZbWCDqLRAvC
         egTw==
X-Forwarded-Encrypted: i=1; AL+hErFqQLIkr/zXLUAbq7afRYZZ1hLPOc7j6eLH+4BlCqehHdagYE+Tg11KnNn9teEz8bFfa8SkvJl9JQ==@kvack.org
X-Gm-Message-State: AB4q+uHksQVZhXfrDRGq+fpHR8STJ+HibPpQcD5NcUEZ7t4GipqOgdJk
	sUd8ySDFw174LuHOx4CqIQZ4G3iRlFHbBMUqji+3x7B7cneDLtOVU4bX4d3XnUfH/8iSwkGP9Lt
	JTDCUvt+FCJ2yXA==
X-Received: from iobfj5.prod.google.com ([2002:a05:6602:645:b0:9eb:59fa:ac28])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:da45:0:b0:71b:16dd:fc29 with SMTP id 006d021491bc7-71f6b7527e5mr347806eaf.68.1797371654879;
 Tue, 15 Dec 2026 13:54:14 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:51 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-6-dmatlack@google.com>
Subject: [PATCH v3 05/20] PCI: Add an offset-indexed saved config store for
 capability registers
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
X-Stat-Signature: xxgrtxsnjhekspzqcu6d19krcuarrr4s
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 13CF9100016
X-HE-Tag: 1797371655-704918
X-HE-Meta: U2FsdGVkX1/XBPJA4+088iIzjyea+t5LosHTowGVc6G0ORX3Xf4bC/VHbll/3k+mjx22WO1yJ4zK7FCjZaqDoaAP6ji4yN2U+tH0C/wEB5tOtAJOgeNfByky1kfnvObBODp+myflVGug0wR9aR7beTPXvqQI4TPnfzTpZ3aKyLRW1rw6W9/FlUAE8VjKwBSKWCy0nbBnm/7Bl4HBT8GuUhgmbt4swnhhHgNxjkQhIghfTCAbBGZVho97/iC7Xpl2vm6v0ziDKldVmoTsRz+2veA6+n1lZEtChvGXRuxp0DPdhyuJ/Kq+GXkimvEpK3K8+25mVjcLZSvcNAoBDw4ITy+e2VKPW99xvQRBW8bfhdP4WsD7TKTumRv+8QWvGzgTZg+0AuxdP4P0VvDuQxFxMpS0UEe3caLjAgBS/q7B2xh0s+Pf7JjTpMnYhUtrqlDJYAOIQrYEb9ZlG/AzJn/90HEvtCtnqjgBBzNI5F2ZLXoWpmdc0bN4Q/EGRBofhrky6MXGHjOtjgoriOiXkZyfDhcriHG51fsrnNk6dbD9e11fLyD0OMbWnXw6kCgiVrc81Jg7YHe5EkT3o7mKrPAP+kIuQL/uY9IOY6RPY3DFh8vOboN61lVpEPmSYKqsj2NlE3zZ/tF2b2ZkVhrDO8Mjy3nMPD4l6rRPLNkLVYrxLabmfUD2yMtkKgUiTOhsNxbelg8KCjNayxowvlu5KFoEhEi7yV+OPAXkrlQ5T3USgqo2mPx/o6s9jh07xIoDmJgNmTboXbcgajZTa0Ze+p27ei2Og7U/yrqH8cR5WoCeGt0QXfjnU2GlQ3jZ3EuwexXg+CJu6H5GGO0RjGDLFe8JL4icYXmWbp09CXY1veQMGxdQV3ZaALeGETICKL7KGeO6yR/HE82YHoSUxhU/LZeXu37ZXC0u1NMMhoT8oNMy+NojLrKiIltn2c145v4CffDTeZ2VjE6b5fDK6Mm4e8w
 VVEmsY4r
 D2UZemM7g3YYJ9aimxTL0NT5b/grArY0ArebwGZjAWSYw7j7a59JBOeEdF9GiFJTpSKl9fjWJfFXcKhMlqqMg6doQ8TQKlUR7k7RL3zEiD2whqSPgsE3IfX9wD9adi1Tt0XvxfvEoK/lrHz8mrL+kYHZvc5q0nNy4ipljGKO42mVbLGnnzHr97SQn/SRbzT/04ZPlAGMqchVGcYNujUEt1ipNGPLoHUEBkx6ihk1i+Y6JQxdy+S7gqrWg28H/OXnT7q+YLyX8sgZRMfPn+TO96FrL9/8OGjjRhwEPfciOcfOf+1d8vvqYiH9lJfXdSxGOp1Pm+1aYWmI01dh65BxImeDxgPnZ96Flqqo9UjvAJ391zNbzXNJtaX3UYbd36gTs5KLRLXUaMgzPcN6wUocq5ZKZ7awIlZUp2nrfekTtv8Bi2P1el4A3nuZG1ebOptwXs7jiG+LIhMM1UAYMLWQsWhFw81jlHdpmGinS0tCO8SeQD02AbBH26iEOjqd5WSFWa5mJEuIOklHcSSZAugITu5gR8oQiu/SUnoubAhRgsn31vPixFpifbW5ISfiJBa1LPR7K/j8IBi6SXFiJF8WWaNs45nfb+QE/GV/SbK0CtNKqHqy5ED/1EKOyDb0SIRLLuWS2+SQh+VomAOaKadnxbBpfnpvKIT5BSQp88khRLcjqQrfvc9q7cHnBzP0+f/WHXQJrNsDG8b4Zczv2e+pbhZEEnc/irOf7lc0lWl5FRuRzNaLGdlR3b3kkccHKLE10EnWfMo7CVw5XUyzRmgTxPAI7uJgyBuRLkQjOwTKeCtmYDjQTOPrOs+Sa1MgcItylOy3Hy4ZwYWn8e2tWi+0MUIjmAw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend struct pci_saved_config so that it can hold capability registers
as well as the configuration space header, indexed by the offset of each
register in configuration space. Registers beyond the header are
reserved during device setup, and their values are allocated in one
piece once every capability has been initialized.

Today each capability that has state to preserve across a reset owns a
separate save buffer, allocated by pci_add_cap_save_buffer() and found
by capability ID. The layout of each buffer is private to the code that
saves and restores that capability: a dense array of whichever registers
that code happens to save, in whichever order it saves them.

That has a few consequences:

  - Each capability allocates its own buffer, at ten call sites (plus
    one hand-built by a quirk) that can each fail independently. Four
    of them (AER, DPC, PTM, TPH) ignore the failure, and the save paths for
    those capabilities return quietly when the buffer is missing, so
    nothing in the PCI core reports which capability was left unsaved.

  - The layout is defined by the kernel rather than by the device, so it
    changes whenever the core starts or stops saving a register.

  - Nothing ties a saved value back to the register it came from, so
    the buffers cannot be handed to a different kernel, e.g. across a
    Live Update.

Reserve registers by configuration space offset during device setup
instead. Reserving a register sets a bit in a per-device bitmap with one
bit per DWORD of configuration space, so a register's position in the
store follows from its offset, and whether it is saved is recorded in
the bitmap. The bits for the header are always set, so the bitmap
describes everything that is saved for the device. The header itself
stays embedded in struct pci_dev and is looked up without the bitmap, so
it is saved and restored even if nothing else can be.

Size the bitmap from pci_dev.cfg_size and allocate it at the start of
pci_init_capabilities(): 8 bytes for a device with 256 bytes of
configuration space, 128 bytes for one with 4096. cfg_size is final by
then. pci_setup_device() sets it and runs the early fixups, and
pci_device_add() runs the header fixups, before calling
pci_init_capabilities(). Allocate the values for the reserved DWORDs at
the end of pci_init_capabilities(), once their number is known. struct
pci_dev grows by 24 bytes on x86_64 (2480 to 2504), not counting the
bitmap and the values, which are allocated separately.

Either allocation can fail. Report it once, with pci_err(), and leave the
store unavailable: reservations then fail with -ENOMEM, nothing beyond
the header is saved, and the header is still saved and restored. Add
pci_saved_config_available() so that callers of the accessors for saved
capability values, which WARN if the store is missing, can check for
that once.

Save registers a DWORD at a time, since configuration space reads have
no side effects, but restore them at their own width: neighbouring
registers within a DWORD may be RW1C or may not tolerate being written,
e.g. PCI_EXP_DEVCTL and PCI_EXP_DEVSTA share a DWORD. Access saved
values with READ_ONCE() and WRITE_ONCE(), so that a reader never sees a
partially updated DWORD, but add no locking: callers serialize updates
to a given register as they did before.

Refuse a reservation that runs past cfg_size with a one-time pci_warn(),
since the offset came from the device, and remember that the device's
saved state is incomplete. WARN on other misuse, such as reserving a
register before pci_saved_config_init() or accessing one that was never
reserved, which indicates a kernel bug.

No capability uses this yet. Subsequent patches convert them one at a
time, after which the per-capability buffers are removed.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.h          |  16 ++
 drivers/pci/probe.c        |   7 +
 drivers/pci/saved-config.c | 381 +++++++++++++++++++++++++++++++++++--
 include/linux/pci.h        |  23 ++-
 4 files changed, 408 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index f703a00a3e41..b59464296827 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -267,6 +267,22 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
 
+/* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
+#define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
+
+void pci_saved_config_init(struct pci_dev *dev);
+void pci_saved_config_finalize(struct pci_dev *dev);
+void pci_saved_config_release(struct pci_dev *dev);
+bool pci_saved_config_available(struct pci_dev *dev);
+int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
+			     unsigned int len);
+bool pci_saved_config_reserved(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_save_word(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_save_dword(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_restore_word(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_restore_dword(struct pci_dev *dev, unsigned int off);
+u16 pci_saved_config_get_word(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_set_word(struct pci_dev *dev, unsigned int off, u16 val);
 void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
 
 #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 2e84fc3d5df9..39e2e0ef75cc 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2484,6 +2484,7 @@ static void pci_release_capabilities(struct pci_dev *dev)
 	pci_rcec_exit(dev);
 	pci_iov_release(dev);
 	pci_free_cap_save_buffers(dev);
+	pci_saved_config_release(dev);
 }
 
 /**
@@ -2665,6 +2666,9 @@ static void pci_imm_ready_init(struct pci_dev *dev)
 
 static void pci_init_capabilities(struct pci_dev *dev)
 {
+	/* Before any capability reserves saved registers */
+	pci_saved_config_init(dev);
+
 	pci_ea_init(dev);		/* Enhanced Allocation */
 	pci_msi_init(dev);		/* Disable MSI */
 	pci_msix_init(dev);		/* Disable MSI-X */
@@ -2693,6 +2697,9 @@ static void pci_init_capabilities(struct pci_dev *dev)
 
 	pcie_report_downtraining(dev);
 	pci_init_reset_methods(dev);
+
+	/* No capability may reserve saved registers after this */
+	pci_saved_config_finalize(dev);
 }
 
 /*
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 26ffba2c7980..0ee6f22f3d00 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -2,20 +2,255 @@
 /*
  * Saved configuration space.
  *
- * pci_save_state() saves a device's configuration space header, and
- * pci_restore_state() writes it back. Code that needs to read or change the
- * saved values in between uses the accessors below, so that it does not
- * depend on how the PCI core stores them.
+ * The configuration space registers that the PCI core saves and restores
+ * across resets and power transitions are kept in struct pci_saved_config,
+ * indexed by the offset of each register in the device's configuration
+ * space. The layout of the saved state is therefore described by the device
+ * rather than by the kernel, and does not change when the PCI core starts or
+ * stops saving a given register.
+ *
+ * The configuration space header is always saved, in an array embedded in
+ * struct pci_dev so that saving it cannot fail. Any other register is saved
+ * only if it was reserved during device setup. All reservations must be made
+ * before the store is finalized, which lets their values be held in a single
+ * allocation.
+ *
+ * Registers are saved a DWORD at a time, since configuration space reads
+ * have no side effects. Restoring is done at the width of the register being
+ * restored, because neighbouring registers within the same DWORD may not
+ * tolerate being written.
+ *
+ * Saved values are read and written with READ_ONCE() and WRITE_ONCE(), but
+ * the store has no lock: callers serialize updates to a given register as
+ * they did before.
  */
 
+#include <linux/bitmap.h>
 #include <linux/pci.h>
+#include <linux/slab.h>
 
 #include "pci.h"
 
-static bool pci_saved_config_valid_off(unsigned int off)
+/* Number of bits in pci_saved_config.dword_map, one per DWORD */
+static unsigned int pci_saved_config_nbits(struct pci_dev *dev)
+{
+	return DIV_ROUND_UP(dev->cfg_size, sizeof(u32));
+}
+
+/* Bit offset of the register at @off within its containing DWORD */
+static unsigned int pci_saved_config_shift(unsigned int off)
+{
+	return 8 * (off & (sizeof(u32) - 1));
+}
+
+/**
+ * pci_saved_config_available - test whether the store for registers beyond
+ *				the header was allocated
+ * @dev: the PCI device
+ *
+ * Room for the registers that are reserved beyond the configuration space
+ * header is allocated during device setup. If that allocation failed, only
+ * the header is saved.
+ *
+ * Return: true if the store has been allocated, false otherwise.
+ */
+bool pci_saved_config_available(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	return cfg->dword_map && cfg->dword_val;
+}
+
+/**
+ * pci_saved_config_reserved - test whether a register is saved
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Return: true if the DWORD containing @off is saved, i.e. it is part of the
+ * configuration space header, or it was reserved and the store is available.
+ * False otherwise.
+ */
+bool pci_saved_config_reserved(struct pci_dev *dev, unsigned int off)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int dword = off / sizeof(u32);
+
+	if (dword < PCI_STD_HEADER_DWORDS)
+		return true;
+
+	if (!pci_saved_config_available(dev) ||
+	    dword >= pci_saved_config_nbits(dev))
+		return false;
+
+	return test_bit(dword, cfg->dword_map);
+}
+
+/*
+ * Return a pointer to the saved DWORD that contains the register at off, or
+ * NULL if that DWORD is not saved. Header DWORDs are in cfg->header and are
+ * found without the bitmap, so that the header is saved and restored even if
+ * the store could not be allocated. Other DWORDs are packed into
+ * cfg->dword_val in bitmap order.
+ */
+static u32 *pci_saved_config_ptr(struct pci_dev *dev, unsigned int off)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int dword = off / sizeof(u32);
+
+	if (dword < PCI_STD_HEADER_DWORDS)
+		return &cfg->header[dword];
+
+	if (!pci_saved_config_reserved(dev, off))
+		return NULL;
+
+	return &cfg->dword_val[bitmap_weight(cfg->dword_map, dword) -
+			       PCI_STD_HEADER_DWORDS];
+}
+
+/*
+ * Like pci_saved_config_ptr(), for callers that expect the register at @off
+ * to be saved.
+ *
+ * Reaching a register that was never reserved is a kernel bug, unless a
+ * reservation was refused because the device described a register beyond the
+ * end of its configuration space; that was reported when it happened.
+ *
+ * If the store is not available, WARN only if @need_store is set. Saving and
+ * restoring are best effort, and run on every device, so they quietly skip
+ * registers then. Callers that read or change a saved value check
+ * pci_saved_config_available() first.
+ */
+static u32 *pci_saved_config_lookup(struct pci_dev *dev, unsigned int off,
+				    bool need_store)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	u32 *ptr = pci_saved_config_ptr(dev, off);
+
+	if (ptr)
+		return ptr;
+
+	if (!pci_saved_config_available(dev))
+		WARN_ONCE(need_store,
+			  "%s: no saved config store for offset %#x\n",
+			  pci_name(dev), off);
+	else
+		WARN_ONCE(!cfg->incomplete,
+			  "%s: config space offset %#x was not reserved\n",
+			  pci_name(dev), off);
+
+	return NULL;
+}
+
+/**
+ * pci_saved_config_reserve - reserve room to save a register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @len: size of the register in bytes
+ *
+ * Reserve room to save the register at @off, which may then be saved with
+ * pci_saved_config_save_word() and friends. Must be called during device
+ * setup, after pci_saved_config_init() and before the store is finalized.
+ * The configuration space header is always saved, and cannot be reserved.
+ *
+ * Return: 0 on success, -ENOMEM if the store could not be allocated, or
+ * another negative errno if the register cannot be saved.
+ */
+int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
+			     unsigned int len)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int first, last;
+
+	if (WARN_ON_ONCE(!cfg->initialized))
+		return -EINVAL;
+
+	if (WARN_ON(cfg->finalized))
+		return -EBUSY;
+
+	if (WARN_ON(!len || off < PCI_STD_HEADER_SIZEOF))
+		return -EINVAL;
+
+	/* pci_saved_config_init() reported the failure */
+	if (!cfg->dword_map)
+		return -ENOMEM;
+
+	/*
+	 * Capability sizes and table offsets can come from the device, so a
+	 * malformed or unresponsive device can describe a range that runs past
+	 * the end of its configuration space. That is not a kernel bug, so
+	 * warn about it once per device rather than WARN.
+	 */
+	if (off + len > dev->cfg_size) {
+		if (!cfg->incomplete)
+			pci_warn(dev, "not saving %u bytes at config space offset %#x, beyond config space size %#x\n",
+				 len, off, dev->cfg_size);
+		cfg->incomplete = true;
+		return -EINVAL;
+	}
+
+	first = off / sizeof(u32);
+	last = (off + len - 1) / sizeof(u32);
+
+	bitmap_set(cfg->dword_map, first, last - first + 1);
+
+	return 0;
+}
+
+/**
+ * pci_saved_config_save_dword - save a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_save_dword(struct pci_dev *dev, unsigned int off)
 {
-	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
-			     !IS_ALIGNED(off, sizeof(u32)));
+	u32 *ptr = pci_saved_config_lookup(dev, off, false);
+	u32 val;
+
+	if (!ptr)
+		return;
+
+	pci_read_config_dword(dev, ALIGN_DOWN(off, sizeof(u32)), &val);
+	WRITE_ONCE(*ptr, val);
+}
+
+/**
+ * pci_saved_config_save_word - save a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_save_word(struct pci_dev *dev, unsigned int off)
+{
+	pci_saved_config_save_dword(dev, ALIGN_DOWN(off, sizeof(u32)));
+}
+
+/**
+ * pci_saved_config_restore_dword - restore a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_restore_dword(struct pci_dev *dev, unsigned int off)
+{
+	u32 *ptr = pci_saved_config_lookup(dev, off, false);
+
+	if (ptr)
+		pci_write_config_dword(dev, off, READ_ONCE(*ptr));
+}
+
+/**
+ * pci_saved_config_restore_word - restore a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_restore_word(struct pci_dev *dev, unsigned int off)
+{
+	u32 *ptr = pci_saved_config_lookup(dev, off, false);
+	u32 val;
+
+	if (!ptr)
+		return;
+
+	val = READ_ONCE(*ptr);
+	pci_write_config_word(dev, off, val >> pci_saved_config_shift(off));
 }
 
 /**
@@ -23,34 +258,146 @@ static bool pci_saved_config_valid_off(unsigned int off)
  * @dev: the PCI device
  * @off: offset of the register in configuration space
  *
- * Only the configuration space header can be read with this, i.e. @off must
- * be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ * The configuration space header can always be read. Any other register must
+ * have been reserved, and the store must be available.
  *
- * Return: the value of the register saved by pci_save_state(), or 0 if @off
- * is not valid.
+ * Return: the saved value of the register, or 0 if it is not saved.
  */
 u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 {
-	if (!pci_saved_config_valid_off(off))
+	u32 *ptr;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(off, sizeof(u32))))
 		return 0;
 
-	return dev->saved_config.header[off / sizeof(u32)];
+	ptr = pci_saved_config_lookup(dev, off, true);
+
+	return ptr ? READ_ONCE(*ptr) : 0;
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
+/**
+ * pci_saved_config_get_word - get the saved value of a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Return: the saved value of the register, or 0 if it is not saved.
+ */
+u16 pci_saved_config_get_word(struct pci_dev *dev, unsigned int off)
+{
+	u32 dword;
+
+	dword = pci_saved_config_get_dword(dev, ALIGN_DOWN(off, sizeof(u32)));
+
+	return dword >> pci_saved_config_shift(off);
+}
+
 /**
  * pci_saved_config_set_dword - change the saved value of a 32-bit register
  * @dev: the PCI device
  * @off: offset of the register in configuration space
  * @val: value to save
  *
- * Only the configuration space header can be changed with this, i.e. @off
- * must be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ * The configuration space header can always be changed. Any other register
+ * must have been reserved, and the store must be available.
  */
 void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 {
-	if (!pci_saved_config_valid_off(off))
+	u32 *ptr;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(off, sizeof(u32))))
 		return;
 
-	dev->saved_config.header[off / sizeof(u32)] = val;
+	ptr = pci_saved_config_lookup(dev, off, true);
+	if (ptr)
+		WRITE_ONCE(*ptr, val);
+}
+
+/**
+ * pci_saved_config_set_word - change the saved value of a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @val: value to save
+ */
+void pci_saved_config_set_word(struct pci_dev *dev, unsigned int off, u16 val)
+{
+	unsigned int shift = pci_saved_config_shift(off);
+	u32 *ptr = pci_saved_config_lookup(dev, off, true);
+	u32 dword;
+
+	if (!ptr)
+		return;
+
+	dword = READ_ONCE(*ptr) & ~((u32)U16_MAX << shift);
+
+	/* A single store, so a concurrent reader never sees a partial update */
+	WRITE_ONCE(*ptr, dword | ((u32)val << shift));
+}
+
+/**
+ * pci_saved_config_init - prepare to reserve saved registers
+ * @dev: the PCI device
+ *
+ * Called during device setup, before any capability reserves registers. The
+ * size of the device's configuration space is final by then.
+ */
+void pci_saved_config_init(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	cfg->initialized = true;
+
+	cfg->dword_map = bitmap_zalloc(pci_saved_config_nbits(dev), GFP_KERNEL);
+	if (!cfg->dword_map) {
+		pci_err(dev, "unable to allocate saved config bitmap\n");
+		return;
+	}
+
+	/* The header is always saved */
+	bitmap_set(cfg->dword_map, 0, PCI_STD_HEADER_DWORDS);
+}
+
+/**
+ * pci_saved_config_finalize - allocate room for a device's saved registers
+ * @dev: the PCI device
+ *
+ * Called once every capability that reserves registers has been initialized.
+ * No register may be reserved after this.
+ */
+void pci_saved_config_finalize(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	cfg->finalized = true;
+
+	if (!cfg->dword_map)
+		return;
+
+	cfg->nr_dwords = bitmap_weight(cfg->dword_map,
+				       pci_saved_config_nbits(dev)) -
+			 PCI_STD_HEADER_DWORDS;
+
+	/*
+	 * Allocate even if nothing was reserved: the allocation then returns
+	 * ZERO_SIZE_PTR, which is enough to mark the store available.
+	 */
+	cfg->dword_val = kzalloc_objs(*cfg->dword_val, cfg->nr_dwords,
+				      GFP_KERNEL);
+	if (!cfg->dword_val)
+		pci_err(dev, "unable to allocate %u saved config registers\n",
+			cfg->nr_dwords);
+}
+
+/**
+ * pci_saved_config_release - free a device's saved registers
+ * @dev: the PCI device
+ */
+void pci_saved_config_release(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	kfree(cfg->dword_val);
+	cfg->dword_val = NULL;
+	bitmap_free(cfg->dword_map);
+	cfg->dword_map = NULL;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 1385ac94845c..6140f52f19d9 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -336,14 +336,33 @@ struct pci_vpd {
 
 /**
  * struct pci_saved_config - a device's saved configuration space
- * @header: the configuration space header
+ * @header: the configuration space header, which is always saved
+ * @nr_dwords: number of DWORDs reserved beyond the header, i.e. entries in
+ *	       @dword_val
+ * @initialized: set once pci_saved_config_init() has run, whether or not
+ *		 @dword_map could be allocated
+ * @finalized: set once pci_saved_config_finalize() has run, after which
+ *	       nothing may be reserved
+ * @incomplete: set if the device described a register beyond the end of its
+ *		configuration space, so a reservation was refused
+ * @dword_map: one bit per DWORD of configuration space, up to
+ *	       pci_dev.cfg_size, set if that DWORD is saved. The bits for the
+ *	       header are always set.
+ * @dword_val: saved values of the reserved DWORDs beyond the header, in
+ *	       ascending configuration space offset order
  *
  * Private to the PCI core, defined here only so that it can be embedded in
  * struct pci_dev. The header is embedded so that saving it cannot fail. Use
- * pci_saved_config_get_dword() to read a saved value.
+ * the pci_saved_config_*() accessors.
  */
 struct pci_saved_config {
 	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+	u16		nr_dwords;
+	bool		initialized;
+	bool		finalized;
+	bool		incomplete;
+	unsigned long	*dword_map;
+	u32		*dword_val;
 };
 
 struct irq_affinity;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


