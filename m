Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D159606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=XJtPdYIt;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=swK0Va38
Received: by kanga.kvack.org (Postfix)
	id A3BC76B05B6; Fri,  4 Dec 2026 06:43:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A12A56B05B9; Fri,  4 Dec 2026 06:43:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 902136B05BA; Fri,  4 Dec 2026 06:43:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6A1186B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:43:47 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F14ABA03A3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:43:46 +0000 (UTC)
X-FDA: 85506116052.06.C6467CF
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	by imf11.hostedemail.com (Postfix) with ESMTP id E59F340002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:43:44 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=XJtPdYIt;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=swK0Va38;
	spf=none (imf11.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384625;
	b=5rLOb1xgNLFlfP3/da5IaHNR3jkTo9Wo2CngN7ywG3OP//4pesimf9A1GJ5ILLGX7S4Ryh
	WBckuV/i046G1aRN4TJRjqCBiL06St8g39kOYOtFfnvVUXjHBnGEpi/nEBfXQQAVMJjNLH
	I3gdVGctMCTp23tUHMOFVzrxWBOOD1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=841p8xTN9esccK9ko7ULNKn0IaAee4nGxMeoU6kqKzI=;
	b=V2zBpWCHqOQ/Rlcj9x9/jsg3uFzCA++s6MNqIpxwxAiVMrNMQkwMZgQT+u1eN8pEhoQcU4
	+XCifr2Tim28KsJq0IPn29LHp0mo0/uexYs+Tssgf42QMcKTNbILm2k+qM3ki+SDI1ZKxX
	FrGEqiTnEy7gVdke5HEJfDdtdz7S3k4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=XJtPdYIt;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=swK0Va38;
	spf=none (imf11.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se;
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796384624; x=1796989424;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=841p8xTN9esccK9ko7ULNKn0IaAee4nGxMeoU6kqKzI=;
	b=XJtPdYItc8oPgHAmtuI9chD1O2GVxytAN47mK07cIojWGDI5qOEKIovbhBBU1kr43sumUbe4G8Z+k
	 z0F+jx+6sxi9bm/77+kM1+b1ZWc9nlwF7Qbq9HBpRmfyqtp7vWcBmD1JWnpoSivOy1SzFl7K5JjYSS
	 rIJoPiSnEgsaLoRSOfkqSmTO7v7n0pHubWUqAtl5TvcVRdoBKqQSZXfzRrfUzxHVKauneM9xhIGfiv
	 qxpCkju1/YKefi9XIkdn2qwYEgthJ+z9R48UvOGkgPikqjNt96ZLekR7Sx92rPxvc7xtfhQvXbHVdU
	 MdEom6jNsBRJf8TREXRuAqJESKGVF+A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796384624; x=1796989424;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=841p8xTN9esccK9ko7ULNKn0IaAee4nGxMeoU6kqKzI=;
	b=swK0Va38c2EA/dOYt9HHbQkLmYf+Ss/voD34LPlnXNnfZw/QT57fhN7/2WVYwo8uoAQaqrwYzTbwS
	 PC1mutGCA==
X-HalOne-ID: f0b48325-efd7-11f1-bc69-0f431d14daeb
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay4.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id f0b48325-efd7-11f1-bc69-0f431d14daeb;
	Fri, 04 Dec 2026 11:43:42 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Jens Axboe <axboe@kernel.dk>,
	Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v3 3/3] rust: block: add rbrd, a RAM backed block driver
Date: Fri,  4 Dec 2026 12:43:36 +0100
Message-ID: <20261204114336.243728-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E59F340002
X-Rspam-User:
X-Stat-Signature: jbbu7gc8mfbc68x3sh4bop6ctphzdymx
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796384624-528772
X-HE-Meta: U2FsdGVkX18rBgj1LZNLyuhAGSfOS2FYLz88VJhj75MCtZK6X1Fb5dBIKEUKuN4watZ0SnGqe5JYIcxYcxrpjDOk2lAQLWWHoGUEbcYVdZJ6DNjJeww1zwHWwIj7J7iweaXxTo1cJZDYyr9oX7DDiF1b3vWcfImaC76pFu9pCbfMl94W1VzFRC2AV18FKpLcjh0P5HLRFGk3jueiNDKy1kXMCmnDwEglvTjYwtL9vS76xdnqUb1jL2tERzcJgzTv2ehpN8Fr9EE5cA5oJmEZ1JTvP3uzvDZdXtWaCuM0VXN2/MnCtqhd39jxI3+7nWuN1XuwtjkF5EaY3uh8efBFVUBknF8OsGQRNOCNlNEKtipbtl9P5xsG2Sv65B5Id3Js4BQJi0lLFx2eg/WENexzP8Sa8EmDWs/bJyh3BjobWHmhWg9RgtO9x2GTeruzdF1SokZ3ANHzxaykA4jHuOb3B5RL+F4GKpHd00OwVCuou6AKVQQ4Gl9H2ck2WhjPt60KgvOjhjEAHpiU1ud/8sO/rsBtW+cz9D7fZg8fImnvziuSqucOv7IfnJebFkVSrL0ipzVe3OGSzStrtSQAKuHIwfFPjkXnm7CTCm2HCezVUt/vQriDYceftKMneWmwdJobNtU8UDOfs+Vasy/FtqWoUCCAmWunUQI1bFoltzie9e9eH2Q8wtFjQjGfIEa7aNO2dCVUPRrFEa5qaT5pW9+Lo0/KkyePbQB5DQ5QZknaJeXxKaO2NYjOPd/FF0hVfKVDBQb+LE50V1RXHDO4EI/LTVZpvEnsRgG2u6ROMNrFX82unye4oQ9yo7E0INjfQQD0gMSExJeRA5UPasqsomFhxp4t6Pv0BnlNV5BsrdQZ2j8runm+5K6XfomP//O/oSDcYjIbAis5s6bU/yCtLSxx+RWwnJqilesw8csJ+QjPFR5JpfPjEz2ZrWur46NHZWb0gJtrTIumY2RNcCmFuNW
 t93+FRnU
 lsmXXpmQt55j0wvPUlu7QoxAxuLOQdCE+qfmTVQIACyT7/bfa8dDvMmEw8nVYTAemg0zbCARcrwF1o7dGEQKZ7obyklcBmgIQlUX69drBS8J5i7LgwVGKHl2FTDg61OU6CRtAimvw58rvFTks679FhI6gNJ1i7IKMHlTEGXnoaYawIAGA0ihWGj/dw9kxG2fLeIOjUyR9K+T5Ta6pGIH1hUJf1AHeY55i0SJJMS1vy95jhRT7485V7R875I0p5i/TYne4yv35yx1Ds/bh/hVouby+YO85fjeXJj4Aqf9M0gjTQnhwTlkcaVa8zgdrjLuiVeo0Hmq/VhaDoQPBTvwb8IYfI+3NoC37eIjhJz6sHiyYhhbB5k/NCo7812rkba83EmFMIEtbQrtmSK7sj5Q6YSTdcAaLQdJbhpIUVluiJep3hO/ulHzopkuz28Rfx2TwGaRrDjru5FGJ3rrnPrdLLJ1AWcEaftRzecI2njQl0aaPeg06MK0boXBq6Zu1X16Vj9rHqlTzW78EtJV3ke4hfqwMeEebWnSK/YqaszKwyotIue3DULVwkav/y2/GjaogGoS7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a RAM backed block driver written in Rust, based on rnull and
working like brd: pages are allocated on first write, unwritten areas
read as zeroes and discards free the pages they fully cover. Devices
are created through configfs, with `power`, `blocksize` and `size`
(MiB) attributes:

  mkdir /sys/kernel/config/rbrd/rram0
  echo 1 > /sys/kernel/config/rbrd/rram0/power    # adds /dev/rram0

Pages are kept in a flat array of atomic pointers allocated at power on.
Lookups take a speculative reference with `Page::try_get_raw()` and
re-check the slot, like brd_lookup_page(); inserts use a
compare-and-exchange and discards an exchange with null, so the I/O path
takes no lock. The discard granularity is PAGE_SIZE, so that discards
split by the block layer still cover whole pages. Pages are
`Page<Guarded>`s: copies to and from each page are serialized by the bit
spinlock in its `page->private`, as opposed to the existing RAM block
device driver which allows simultaneous reads and writes to pages. Thus,
this driver always keeps data integrity. Data is copied with the bio
`Segment` methods, to and from the slice of page data the lock guard
provides; holes are read from a zeroed page.

Requests are served from queue_rq(). The pages a write needs are
allocated with GFP_NOWAIT before the request is started, so that an
allocation failure can be returned as BLK_STS_RESOURCE and the block
layer retries the request later. There is one hardware queue per CPU,
which also avoids mq-deadline, and a queue depth of 32.

Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 MAINTAINERS                    |   1 +
 drivers/block/Kconfig          |   1 +
 drivers/block/Makefile         |   1 +
 drivers/block/rbrd/Kconfig     |  17 ++
 drivers/block/rbrd/Makefile    |   3 +
 drivers/block/rbrd/configfs.rs | 195 +++++++++++++
 drivers/block/rbrd/rbrd.rs     | 483 +++++++++++++++++++++++++++++++++
 7 files changed, 701 insertions(+)
 create mode 100644 drivers/block/rbrd/Kconfig
 create mode 100644 drivers/block/rbrd/Makefile
 create mode 100644 drivers/block/rbrd/configfs.rs
 create mode 100644 drivers/block/rbrd/rbrd.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 845503be1f28..0893247db93b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4886,6 +4886,7 @@ W:	https://rust-for-linux.com
 B:	https://github.com/Rust-for-Linux/linux/issues
 C:	https://rust-for-linux.zulipchat.com/#narrow/stream/Block
 T:	git https://github.com/Rust-for-Linux/linux.git rust-block-next
+F:	drivers/block/rbrd/
 F:	drivers/block/rnull/
 F:	rust/kernel/block.rs
 F:	rust/kernel/block/
diff --git a/drivers/block/Kconfig b/drivers/block/Kconfig
index 858320b6ebb7..34face102851 100644
--- a/drivers/block/Kconfig
+++ b/drivers/block/Kconfig
@@ -18,6 +18,7 @@ if BLK_DEV
 
 source "drivers/block/null_blk/Kconfig"
 source "drivers/block/rnull/Kconfig"
+source "drivers/block/rbrd/Kconfig"
 
 config BLK_DEV_FD
 	tristate "Normal floppy disk support"
diff --git a/drivers/block/Makefile b/drivers/block/Makefile
index 2d8096eb8cdf..54e3e06fbce1 100644
--- a/drivers/block/Makefile
+++ b/drivers/block/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_BLK_DEV_RNBD)	+= rnbd/
 
 obj-$(CONFIG_BLK_DEV_NULL_BLK)	+= null_blk/
 obj-$(CONFIG_BLK_DEV_RUST_NULL) += rnull/
+obj-$(CONFIG_BLK_DEV_RUST_RAM) += rbrd/
 
 obj-$(CONFIG_BLK_DEV_UBLK)			+= ublk_drv.o
 obj-$(CONFIG_BLK_DEV_ZONED_LOOP) += zloop.o
diff --git a/drivers/block/rbrd/Kconfig b/drivers/block/rbrd/Kconfig
new file mode 100644
index 000000000000..94b836d3ff35
--- /dev/null
+++ b/drivers/block/rbrd/Kconfig
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Rust RAM backed block device driver configuration
+
+config BLK_DEV_RUST_RAM
+	tristate "Rust RAM block device driver (Experimental)"
+	depends on RUST && CONFIGFS_FS
+	help
+	  This is a RAM backed block device driver written in Rust, based
+	  on the Rust null block driver. Like the C brd driver, it stores
+	  device contents in pages allocated on demand. Devices are created
+	  and configured through configfs under /sys/kernel/config/rbrd/.
+
+	  Device contents are lost when a device is powered off or the
+	  module is unloaded.
+
+	  If unsure, say N.
diff --git a/drivers/block/rbrd/Makefile b/drivers/block/rbrd/Makefile
new file mode 100644
index 000000000000..ae8aaeb33dbe
--- /dev/null
+++ b/drivers/block/rbrd/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+
+obj-$(CONFIG_BLK_DEV_RUST_RAM) += rbrd.o
diff --git a/drivers/block/rbrd/configfs.rs b/drivers/block/rbrd/configfs.rs
new file mode 100644
index 000000000000..a61adee8dd1c
--- /dev/null
+++ b/drivers/block/rbrd/configfs.rs
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0
+
+use super::RamDisk;
+use kernel::{
+    block::mq::gen_disk::{
+        GenDisk,
+        GenDiskBuilder, //
+    },
+    configfs::{
+        self,
+        AttributeOperations, //
+    },
+    configfs_attrs,
+    fmt::Write as _,
+    new_mutex,
+    page::PAGE_SIZE,
+    prelude::*,
+    str::{
+        kstrtobool_bytes,
+        CString, //
+    },
+    sync::{
+        Arc,
+        Mutex, //
+    }, //
+};
+
+pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Config>, Error> {
+    let item_type = configfs_attrs! {
+        container: configfs::Subsystem<Config>,
+        data: Config,
+        child: DeviceConfig,
+        attributes: [
+            features: 0,
+        ],
+    };
+
+    kernel::configfs::Subsystem::new(c"rbrd", item_type, try_pin_init!(Config {}))
+}
+
+#[pin_data]
+pub(crate) struct Config {}
+
+#[vtable]
+impl AttributeOperations<0> for Config {
+    type Data = Config;
+
+    fn show(_this: &Config, page: &mut [u8; PAGE_SIZE]) -> Result<usize> {
+        let mut writer = kernel::str::Formatter::new(page);
+        writer.write_str("blocksize,size,power\n")?;
+        Ok(writer.bytes_written())
+    }
+}
+
+#[vtable]
+impl configfs::GroupOperations for Config {
+    type Child = DeviceConfig;
+
+    fn make_group(
+        &self,
+        name: &CStr,
+    ) -> Result<impl PinInit<configfs::Group<DeviceConfig>, Error>> {
+        let item_type = configfs_attrs! {
+            container: configfs::Group<DeviceConfig>,
+            data: DeviceConfig,
+            attributes: [
+                power: 0,
+                blocksize: 1,
+                size: 2,
+            ],
+        };
+
+        Ok(configfs::Group::new(
+            name.try_into()?,
+            item_type,
+            try_pin_init!(DeviceConfig {
+                data <- new_mutex!(DeviceConfigInner {
+                    powered: false,
+                    block_size: 512,
+                    disk: None,
+                    capacity_mib: 64,
+                    name: name.try_into()?,
+                }),
+            }),
+            core::iter::empty(),
+        ))
+    }
+}
+
+#[pin_data]
+pub(crate) struct DeviceConfig {
+    #[pin]
+    data: Mutex<DeviceConfigInner>,
+}
+
+#[pin_data]
+struct DeviceConfigInner {
+    powered: bool,
+    name: CString,
+    block_size: u32,
+    capacity_mib: usize,
+    disk: Option<Arc<GenDisk<RamDisk>>>,
+}
+
+#[vtable]
+impl configfs::AttributeOperations<0> for DeviceConfig {
+    type Data = DeviceConfig;
+
+    fn show(this: &DeviceConfig, page: &mut [u8; PAGE_SIZE]) -> Result<usize> {
+        let mut writer = kernel::str::Formatter::new(page);
+
+        if this.data.lock().powered {
+            writer.write_str("1\n")?;
+        } else {
+            writer.write_str("0\n")?;
+        }
+
+        Ok(writer.bytes_written())
+    }
+
+    fn store(this: &DeviceConfig, page: &[u8]) -> Result {
+        let power_op = kstrtobool_bytes(page)?;
+        let mut guard = this.data.lock();
+
+        if !guard.powered && power_op {
+            guard.disk = Some(RamDisk::new(
+                &guard.name,
+                guard.block_size,
+                guard.capacity_mib,
+            )?);
+            guard.powered = true;
+        } else if guard.powered && !power_op {
+            // Removes the disk and frees all of its contents.
+            drop(guard.disk.take());
+            guard.powered = false;
+        }
+
+        Ok(())
+    }
+}
+
+#[vtable]
+impl configfs::AttributeOperations<1> for DeviceConfig {
+    type Data = DeviceConfig;
+
+    fn show(this: &DeviceConfig, page: &mut [u8; PAGE_SIZE]) -> Result<usize> {
+        let mut writer = kernel::str::Formatter::new(page);
+        writer.write_fmt(fmt!("{}\n", this.data.lock().block_size))?;
+        Ok(writer.bytes_written())
+    }
+
+    fn store(this: &DeviceConfig, page: &[u8]) -> Result {
+        let mut guard = this.data.lock();
+        if guard.powered {
+            return Err(EBUSY);
+        }
+
+        let text = core::str::from_utf8(page)?.trim();
+        let value = text.parse::<u32>().map_err(|_| EINVAL)?;
+
+        GenDiskBuilder::<RamDisk>::validate_block_size(value)?;
+        guard.block_size = value;
+        Ok(())
+    }
+}
+
+#[vtable]
+impl configfs::AttributeOperations<2> for DeviceConfig {
+    type Data = DeviceConfig;
+
+    fn show(this: &DeviceConfig, page: &mut [u8; PAGE_SIZE]) -> Result<usize> {
+        let mut writer = kernel::str::Formatter::new(page);
+        writer.write_fmt(fmt!("{}\n", this.data.lock().capacity_mib))?;
+        Ok(writer.bytes_written())
+    }
+
+    fn store(this: &DeviceConfig, page: &[u8]) -> Result {
+        let mut guard = this.data.lock();
+        if guard.powered {
+            return Err(EBUSY);
+        }
+
+        let text = core::str::from_utf8(page)?.trim();
+        let value = text.parse::<usize>().map_err(|_| EINVAL)?;
+        if value == 0 {
+            return Err(EINVAL);
+        }
+
+        guard.capacity_mib = value;
+        Ok(())
+    }
+}
diff --git a/drivers/block/rbrd/rbrd.rs b/drivers/block/rbrd/rbrd.rs
new file mode 100644
index 000000000000..057a32c65a37
--- /dev/null
+++ b/drivers/block/rbrd/rbrd.rs
@@ -0,0 +1,483 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! A RAM backed block device driver written in Rust.
+//!
+//! The driver is based on the Rust null block driver and works like the C
+//! `brd` driver: every device stores its contents in pages that are allocated
+//! on the first write to them. Unlike `brd`, the pages are tracked in a flat
+//! array with one slot per page of the device, allocated when the device is
+//! created, instead of in an XArray. Reads of never written areas return
+//! zeroes. Discards free whole pages.
+//!
+//! Devices are created through configfs:
+//!
+//! ```text
+//! mkdir /sys/kernel/config/rbrd/rram0
+//! echo 512 > /sys/kernel/config/rbrd/rram0/size     # MiB
+//! echo 1 > /sys/kernel/config/rbrd/rram0/power      # creates /dev/rram0
+//! ```
+//!
+//! The contents of a device are lost when it is powered off.
+
+mod configfs;
+
+use kernel::{
+    bindings,
+    block::{
+        self,
+        bio::Segment,
+        error::{
+            code::BLK_STS_NOTSUPP,
+            BlkError,
+            BlkResult, //
+        },
+        mq::{
+            self,
+            gen_disk::{
+                self,
+                GenDisk, //
+            },
+            Command,
+            IdleRequest,
+            Operations,
+            TagSet, //
+        }, //
+    },
+    numa::NumaNode,
+    page::{
+        Exclusive,
+        Guarded,
+        Page,
+        PAGE_SHIFT,
+        PAGE_SIZE, //
+    },
+    prelude::*,
+    sync::{
+        aref::ARef,
+        atomic::{
+            Acquire,
+            Atomic,
+            Relaxed,
+            Release, //
+        },
+        Arc, //
+    },
+    types::Owned, //
+};
+
+use core::ptr::{
+    self,
+    NonNull, //
+};
+
+module! {
+    type: RamDiskModule,
+    name: "rbrd",
+    authors: ["Vitaly Wool"],
+    description: "Rust RAM backed block device driver",
+    license: "GPL v2",
+}
+
+#[pin_data]
+struct RamDiskModule {
+    #[pin]
+    configfs_subsystem: kernel::configfs::Subsystem<configfs::Config>,
+}
+
+impl kernel::InPlaceModule for RamDiskModule {
+    fn init(_module: &'static ThisModule) -> impl PinInit<Self, Error> {
+        pr_info!("Rust RAM block driver loaded\n");
+
+        try_pin_init!(Self {
+            configfs_subsystem <- configfs::subsystem(),
+        })
+    }
+}
+
+/// Maximum size of a single discard request.
+///
+/// Discards are processed in atomic context, page by page. Bound the amount of
+/// work done per request; larger discards are split by the block layer.
+const MAX_DISCARD_SECTORS: u32 = (128 << 20) >> block::SECTOR_SHIFT;
+
+/// GFP flags for allocations in the I/O path, which must not sleep.
+fn io_gfp() -> kernel::alloc::Flags {
+    GFP_NOWAIT | __GFP_NOWARN
+}
+
+struct RamDisk;
+
+impl RamDisk {
+    fn new(name: &CStr, block_size: u32, capacity_mib: usize) -> Result<Arc<GenDisk<Self>>> {
+        if capacity_mib == 0 {
+            return Err(EINVAL);
+        }
+
+        let capacity_sectors = u64::try_from(capacity_mib)?
+            .checked_mul(1 << (20 - block::SECTOR_SHIFT))
+            .ok_or(EINVAL)?;
+        let nr_pages = capacity_mib
+            .checked_mul((1 << 20) / PAGE_SIZE)
+            .ok_or(EINVAL)?;
+
+        // One hardware queue per CPU. Besides avoiding contention on a single
+        // hardware context, this keeps blk-mq from attaching the mq-deadline
+        // scheduler, which it does by default for single queue devices.
+        //
+        // Requests are completed within `queue_rq()`, which releases their tag
+        // right away, so only a few tags per queue are ever in use at once. A
+        // small depth keeps the requests preallocated for every queue cheap.
+        let tagset = Arc::pin_init(
+            TagSet::new(
+                kernel::cpu::nr_cpu_ids(),
+                (),
+                32,
+                1,
+                NumaNode::NO_NODE,
+                mq::tag_set::Flags::default(),
+                // Requests complete in `queue_rq()` and never time out; keep
+                // the block layer default.
+                0,
+            ),
+            GFP_KERNEL,
+        )?;
+        let storage = KBox::try_pin_init(Storage::new(nr_pages), GFP_KERNEL)?;
+
+        gen_disk::GenDiskBuilder::new()
+            .capacity_sectors(capacity_sectors)
+            .logical_block_size(block_size)?
+            .physical_block_size(block_size)?
+            .max_hw_discard_sectors(MAX_DISCARD_SECTORS)
+            // Discards free whole pages only; this also makes the block layer
+            // split large discards at page boundaries.
+            .discard_granularity(PAGE_SIZE as u32)
+            .build(fmt!("{}", name.to_str()?), tagset, storage)
+    }
+}
+
+/// A flat array of page slots, one per page of the device.
+///
+/// Each slot is either null or holds a pointer obtained from
+/// [`ARef::into_raw`], i.e. owns one reference to that page.
+struct PageArray(KVVec<Atomic<*mut Page<Guarded>>>);
+
+impl PageArray {
+    fn new(nr_pages: usize) -> Result<Self> {
+        let mut slots = KVVec::with_capacity(nr_pages, GFP_KERNEL)?;
+        for _ in 0..nr_pages {
+            // Cannot fail: the capacity was reserved above.
+            slots.push(Atomic::new(ptr::null_mut()), GFP_KERNEL)?;
+        }
+        Ok(Self(slots))
+    }
+
+    fn slot(&self, index: usize) -> Result<&Atomic<*mut Page<Guarded>>> {
+        self.0.get(index).ok_or(EIO)
+    }
+}
+
+impl Drop for PageArray {
+    fn drop(&mut self) {
+        for slot in self.0.iter() {
+            if let Some(ptr) = NonNull::new(slot.xchg(ptr::null_mut(), Relaxed)) {
+                // SAFETY: Non-null slots hold pointers from `ARef::into_raw`
+                // and own the reference they stand for, which we take back.
+                drop(unsafe { ARef::from_raw(ptr) });
+            }
+        }
+    }
+}
+
+/// The backing store of a RAM disk.
+///
+/// Slot `n` of `pages` holds the page for bytes `n * PAGE_SIZE .. (n + 1) *
+/// PAGE_SIZE` of the device, or null if it was never written or since
+/// discarded.
+///
+/// The slot array is allocated up front and lives as long as the device, so,
+/// unlike the nodes of an XArray, it never needs RCU protection, and no lock is
+/// taken to look up, insert or remove a page: [`Self::lookup_page`] is an
+/// atomic load followed by a speculative reference (see [`Page::try_get_raw`]),
+/// [`Self::try_insert_page`] a compare-and-exchange on an empty slot, and
+/// [`Self::discard`] an exchange with null. The price is 8 bytes of slot per
+/// page of capacity, whether or not it is ever written.
+///
+/// Copies to and from a backing page are serialized by a bit spinlock in its
+/// `page->private` (see [`Page::lock_data`]), which also gives access to the
+/// data of the page as a slice. Unlike the C `brd` driver, overlapping I/O thus
+/// never observes a partially written block. The lock is held only for the
+/// duration of a single copy, never while looking up, allocating or removing a
+/// page.
+#[pin_data]
+struct Storage {
+    pages: PageArray,
+    /// A zeroed page, the source for reads of pages that are not allocated.
+    zero_page: Owned<Page<Exclusive>>,
+}
+
+impl Storage {
+    fn new(nr_pages: usize) -> impl PinInit<Self, Error> {
+        try_pin_init!(Self {
+            pages: PageArray::new(nr_pages)?,
+            zero_page: Page::alloc_exclusive(GFP_KERNEL)?,
+        })
+    }
+
+    /// Looks up the page in `slot`, without taking any lock.
+    ///
+    /// Takes a reference on the page in the slot with an operation that fails
+    /// if the page's reference count has already reached zero, i.e. if a
+    /// concurrent [`Self::discard`] already released it, and then re-reads the
+    /// slot to confirm it still holds the same page. If either fails, it
+    /// retries, like `brd_lookup_page()`, since the slot may have been refilled
+    /// in the meantime. Without the re-check, a page that was concurrently
+    /// discarded and whose memory was reused for something else could be
+    /// mistaken for one that is still ours. See [`Page::try_get_raw`] for more
+    /// on why this is safe.
+    fn lookup_page(slot: &Atomic<*mut Page<Guarded>>) -> Option<ARef<Page<Guarded>>> {
+        loop {
+            let ptr = NonNull::new(slot.load(Acquire))?;
+
+            // SAFETY: Every non-null pointer stored in a slot came from
+            // `ARef::into_raw` on a `Page<Guarded>`, whether or not the page is
+            // (still) owned by this slot. The reference is only dropped, not
+            // used, unless the re-check below confirms that the slot still
+            // holds it, and thus that it is still our page.
+            let Some(page) = (unsafe { Page::try_get_raw(ptr) }) else {
+                // The page was released, which a discard only does after
+                // emptying the slot. The slot is now empty or holds a page a
+                // writer installed since: look again rather than report it
+                // empty.
+                continue;
+            };
+
+            // `try_get_raw()` is fully ordered when it succeeds, so this load
+            // cannot be reordered before it. It is `Acquire` because the slot
+            // may have been emptied and refilled with the same page in the
+            // meantime: the page contents must then be those published by the
+            // `Release` compare-and-exchange in `try_insert_page()` that
+            // refilled it.
+            if slot.load(Acquire) == ptr.as_ptr() {
+                return Some(page);
+            }
+
+            // The slot was concurrently emptied, or now holds a different
+            // page; `page` is not (or no longer) ours to use. Drop our
+            // reference and retry.
+            drop(page);
+        }
+    }
+
+    /// Allocates a page and installs it in `slot` if the slot is still empty.
+    ///
+    /// Returns `None` if another writer installed a page there first, in which
+    /// case the caller looks it up again.
+    fn try_insert_page(slot: &Atomic<*mut Page<Guarded>>) -> Result<Option<ARef<Page<Guarded>>>> {
+        // The page is always zeroed.
+        let page = Page::alloc_guarded(io_gfp() | __GFP_HIGHMEM)?;
+        // Take our own reference before handing the other one to the slot.
+        let ours = page.clone();
+        let ptr = ARef::into_raw(page);
+
+        // `Release` publishes the zeroed page contents, including the cleared
+        // lock bit in `page->private`, along with the pointer, pairing with
+        // the `Acquire` loads in `lookup_page()`. A failed exchange needs no
+        // ordering: its result is not used, and the caller looks the slot up
+        // again with an `Acquire` load.
+        if slot.cmpxchg(ptr::null_mut(), ptr.as_ptr(), Release).is_ok() {
+            return Ok(Some(ours));
+        }
+
+        drop(ours);
+        // SAFETY: `ptr` came from `into_raw` above and was not stored, so we
+        // still own the reference it stands for.
+        drop(unsafe { ARef::from_raw(ptr) });
+        Ok(None)
+    }
+
+    /// Returns the page in `slot`, allocating it if needed.
+    fn get_or_insert_page(slot: &Atomic<*mut Page<Guarded>>) -> Result<ARef<Page<Guarded>>> {
+        loop {
+            if let Some(page) = Self::lookup_page(slot) {
+                return Ok(page);
+            }
+            if let Some(page) = Self::try_insert_page(slot)? {
+                return Ok(page);
+            }
+        }
+    }
+
+    /// Returns the range of page indices covered by `bytes` bytes at `sector`.
+    fn page_range(&self, sector: u64, bytes: u32) -> Result<core::ops::Range<usize>> {
+        let start = sector << block::SECTOR_SHIFT;
+        let end = start + u64::from(bytes);
+        let range =
+            usize::try_from(start >> PAGE_SHIFT)?..usize::try_from(end.div_ceil(PAGE_SIZE as u64))?;
+
+        // The block layer never issues I/O beyond the capacity of the device,
+        // which the array covers in full.
+        if range.end > self.pages.0.len() {
+            return Err(EIO);
+        }
+        Ok(range)
+    }
+
+    /// Allocates the backing pages a write of `bytes` bytes at `sector` needs.
+    ///
+    /// This is done before the request is started, so that an allocation
+    /// failure can be reported to the block layer as `BLK_STS_RESOURCE`, which
+    /// makes it retry the request later.
+    fn populate(&self, sector: u64, bytes: u32) -> Result {
+        for index in self.page_range(sector, bytes)? {
+            let slot = self.pages.slot(index)?;
+            if slot.load(Relaxed).is_null() {
+                Self::get_or_insert_page(slot)?;
+            }
+        }
+        Ok(())
+    }
+
+    /// Transfer all data of `rq` between the request buffers and the backing
+    /// store.
+    fn transfer(&self, rq: &mut Owned<mq::Request<RamDisk>>, write: bool) -> Result {
+        let mut pos = rq.sector() << block::SECTOR_SHIFT;
+        self.page_range(rq.sector(), rq.bytes())?;
+
+        for bio in rq.bio_iter_mut() {
+            for mut segment in bio.segment_iter() {
+                // Each copy stops at the next page boundary of both the
+                // segment and the backing store.
+                while !segment.at_end() {
+                    let slot = self.pages.slot(usize::try_from(pos >> PAGE_SHIFT)?)?;
+                    let page_off = (pos as usize) & (PAGE_SIZE - 1);
+
+                    let len = if write {
+                        Self::write_chunk(&mut segment, slot, page_off)?
+                    } else {
+                        self.read_chunk(&mut segment, slot, page_off)
+                    };
+
+                    pos += len as u64;
+                }
+            }
+        }
+
+        Ok(())
+    }
+
+    fn read_chunk(
+        &self,
+        segment: &mut Segment<'_>,
+        slot: &Atomic<*mut Page<Guarded>>,
+        off: usize,
+    ) -> usize {
+        match Self::lookup_page(slot) {
+            Some(page) => page
+                .lock_data()
+                .with_slice(|data| segment.write(&data[off..])),
+            // Never written; reads as zeroes.
+            None => segment.write(&self.zero_page.as_slice()[off..]),
+        }
+    }
+
+    fn write_chunk(
+        segment: &mut Segment<'_>,
+        slot: &Atomic<*mut Page<Guarded>>,
+        off: usize,
+    ) -> Result<usize> {
+        // The page was allocated by `populate()`, unless a concurrent discard
+        // freed it again since.
+        let page = Self::get_or_insert_page(slot)?;
+        let mut guard = page.lock_data();
+        Ok(guard.with_mut_slice(|data| segment.read(&mut data[off..])))
+    }
+
+    /// Free all backing pages that are entirely covered by the range.
+    fn discard(&self, sector: u64, bytes: u32) {
+        let start = sector << block::SECTOR_SHIFT;
+        let end = start + u64::from(bytes);
+        let first = start.div_ceil(PAGE_SIZE as u64);
+        let last = end >> PAGE_SHIFT;
+
+        for index in first..last {
+            let Some(slot) = usize::try_from(index)
+                .ok()
+                .and_then(|index| self.pages.0.get(index))
+            else {
+                break;
+            };
+
+            // No ordering is needed: discard does not access the page data,
+            // and freeing the page is ordered by its reference count.
+            if let Some(ptr) = NonNull::new(slot.xchg(ptr::null_mut(), Relaxed)) {
+                // SAFETY: Non-null slots hold pointers from `ARef::into_raw`
+                // and own the reference they stand for, which we just took
+                // back by emptying the slot. A concurrent `lookup_page()` that
+                // already took its own reference keeps the page alive until
+                // that reference is dropped too.
+                drop(unsafe { ARef::from_raw(ptr) });
+            }
+        }
+    }
+}
+
+#[vtable]
+impl Operations for RamDisk {
+    type RequestData = ();
+    type QueueData = Pin<KBox<Storage>>;
+    type HwData = ();
+    type TagSetData = ();
+
+    fn new_request_data() -> impl PinInit<Self::RequestData> {
+        Ok(())
+    }
+
+    fn queue_rq(
+        _hw_data: (),
+        storage: Pin<&Storage>,
+        rq: Owned<IdleRequest<Self>>,
+        _is_last: bool,
+    ) -> BlkResult {
+        // Errors returned before the request is started end it with that
+        // status, or, for `BLK_STS_RESOURCE`, make the block layer retry it.
+        match rq.command() {
+            Command::Read | Command::Discard | Command::Flush => {}
+            Command::Write => {
+                if storage.populate(rq.sector(), rq.bytes()).is_err() {
+                    return Err(BlkError::from_blk_status(bindings::BLK_STS_RESOURCE));
+                }
+            }
+            _ => return Err(BLK_STS_NOTSUPP),
+        }
+
+        let mut rq = rq.start();
+
+        let status = match rq.command() {
+            Command::Read => storage.transfer(&mut rq, false),
+            Command::Write => storage.transfer(&mut rq, true),
+            Command::Discard => {
+                storage.discard(rq.sector(), rq.bytes());
+                Ok(())
+            }
+            // There is no volatile cache; data is in RAM once written.
+            _ => Ok(()),
+        };
+
+        match status {
+            Ok(()) => rq.end_ok(),
+            Err(_) => rq.end(bindings::BLK_STS_IOERR),
+        }
+
+        Ok(())
+    }
+
+    fn commit_rqs(_hw_data: (), _storage: Pin<&Storage>) {}
+
+    fn init_hctx(_tagset_data: (), _hctx_idx: u32) -> Result<Self::HwData> {
+        Ok(())
+    }
+
+    fn complete(_rq: ARef<mq::Request<Self>>) {
+        // All requests are completed synchronously in `queue_rq`.
+    }
+}
-- 
2.39.5


